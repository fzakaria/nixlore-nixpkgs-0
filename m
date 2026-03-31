From: "Philipp Riederer" <philipp@riederer.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] okapi-ed: init at 0.4.1
Date: Tue, 31 Mar 2026 07:15:56 +0000
Message-ID: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
In-Reply-To: <505206@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206/commits/24db1431ef2d8f122b7a77d93271e3ef15918033
X-GitHub-Login: toelke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/okapi-ed/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ok/okapi-ed/package.nix

diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
new file mode 100644
index 000000000000..d7ae56cc5f00
--- /dev/null
+++ b/pkgs/by-name/ok/okapi-ed/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  ripgrep,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "okapi-ed";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "nk9";
+    repo = "okapi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xnckb3CMB8lE1oaEbmy8etRGJB5BuSoHts0phXm48uM=";
+  };
+
+  cargoHash = "sha256-g+JbSph5Fplq7SYKnWUpMQdoT989+qOe+kRUK3K+bDk=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/okapi" \
+      --prefix PATH : "${lib.makeBinPath [ ripgrep ]}"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Find lines across files by regex and edit them all at once with your $EDITOR";
+    homepage = "https://github.com/nk9/okapi";
+    license = lib.licenses.asl20;
+    mainProgram = "okapi";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ toelke ];
+  };
+})
