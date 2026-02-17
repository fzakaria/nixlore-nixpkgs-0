From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reef: init at 0.2.0
Date: Tue, 17 Feb 2026 11:45:51 +0000
Message-ID: <491368.patch.85078952dc51@nixpkgs.nixlore.dev>
In-Reply-To: <491368@nixpkgs.nixlore.dev>
References: <491368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491368/commits/85078952dc517d25aaf71d7922a31ddf50c763bf
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reef/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/re/reef/package.nix

diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
new file mode 100644
index 000000000000..dd4254f4557d
--- /dev/null
+++ b/pkgs/by-name/re/reef/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "reef";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ZStud";
+    repo = "reef";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FP7cnqYIICb4JCYk9ytvSp4yxW+xW2SUVqhELdTGLZQ=";
+  };
+
+  cargoHash = "sha256-UmazwJqsWXQK3bniDLyNCLXHrgrF3iHRPugOAkRzhv8=";
+
+  postInstall = ''
+    install -Dm644 fish/functions/*.fish -t $out/share/fish/vendor_functions.d/
+    install -Dm644 fish/conf.d/reef.fish -t $out/share/fish/vendor_conf.d/
+  '';
+
+  nativeCheckInputs = [ versionCheckHook ];
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bash compatibility layer for fish shell";
+    homepage = "https://github.com/ZStud/reef";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nadir-ishiguro ];
+    mainProgram = "reef";
+    platforms = lib.platforms.unix;
+  };
+})
