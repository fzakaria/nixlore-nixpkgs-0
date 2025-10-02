From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] version-cli: change package name to version-cli
Date: Thu, 02 Oct 2025 12:02:03 +0000
Message-ID: <447980.patch.ffc7482dd6b2@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/ffc7482dd6b20ecc2da91e4fa0e5b822c48a0047
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version-cli/package.nix | 34 +++++++++++++++++++++++++
 pkgs/by-name/ve/version/package.nix     | 34 -------------------------
 2 files changed, 34 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ve/version-cli/package.nix
 delete mode 100644 pkgs/by-name/ve/version/package.nix

diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
new file mode 100644
index 000000000000..7e285c6b8ad1
--- /dev/null
+++ b/pkgs/by-name/ve/version-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "version-cli";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "asciimoth";
+    repo = "version";
+    rev = "v${version}";
+    hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
+  };
+
+  vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    install -Dm644 man/version.1 $out/share/man/man1/version.1
+  '';
+
+  meta = {
+    description = "Multi-source semantic version management tool ";
+    homepage = "https://github.com/asciimoth/version";
+    maintainers = with lib.maintainers; [ asciimoth ];
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "version";
+  };
+}
diff --git a/pkgs/by-name/ve/version/package.nix b/pkgs/by-name/ve/version/package.nix
deleted file mode 100644
index 7e285c6b8ad1..000000000000
--- a/pkgs/by-name/ve/version/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule rec {
-  pname = "version-cli";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "asciimoth";
-    repo = "version";
-    rev = "v${version}";
-    hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
-  };
-
-  vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
-
-  postInstall = ''
-    mkdir -p $out/share/man/man1
-    install -Dm644 man/version.1 $out/share/man/man1/version.1
-  '';
-
-  meta = {
-    description = "Multi-source semantic version management tool ";
-    homepage = "https://github.com/asciimoth/version";
-    maintainers = with lib.maintainers; [ asciimoth ];
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    mainProgram = "version";
-  };
-}
