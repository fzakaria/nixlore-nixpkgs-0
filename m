From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thesauromatic: init at 0.1.0
Date: Mon, 09 Nov 2026 18:41:18 +0000
Message-ID: <585627.patch.c14a883ef9e4@nixpkgs.nixlore.dev>
In-Reply-To: <585627@nixpkgs.nixlore.dev>
References: <585627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585627/commits/c14a883ef9e463d48a21dca43cfb8eb092e70dcc
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/th/thesauromatic/package.nix | 39 +++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/th/thesauromatic/package.nix

diff --git a/pkgs/by-name/th/thesauromatic/package.nix b/pkgs/by-name/th/thesauromatic/package.nix
new file mode 100644
index 000000000000..5b4d644893c1
--- /dev/null
+++ b/pkgs/by-name/th/thesauromatic/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "thesauromatic";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "cjrh";
+    repo = "thesauromatic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pDt+6/I6jON3988aliHxQv8mlunHz6ddsi4vIrdUMo0=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-odPhDNicnkj50g8L6GXxA6UvBzVp7lN5NUuRPqZcOtE=";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/thesauromatic happy | grep -qx accidental
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line thesaurus that prints related words one per line";
+    homepage = "https://github.com/cjrh/thesauromatic";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ jtrv ];
+    mainProgram = "thesauromatic";
+  };
+})
