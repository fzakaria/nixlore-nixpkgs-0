From: "Alejandro Soto" <alejandro@34project.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] passExtensions.pass-tail: init at 1.2.0
Date: Mon, 28 Jul 2025 18:15:24 +0000
Message-ID: <429152.patch.c35fe9cd064c@nixpkgs.nixlore.dev>
In-Reply-To: <429152@nixpkgs.nixlore.dev>
References: <429152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429152/commits/c35fe9cd064caf34f697127570c512db2cd2c914
X-GitHub-Login: 3442
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/pass/extensions/default.nix      |  1 +
 pkgs/tools/security/pass/extensions/tail.nix  | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/security/pass/extensions/tail.nix

diff --git a/pkgs/tools/security/pass/extensions/default.nix b/pkgs/tools/security/pass/extensions/default.nix
index 63eb93a890fc..f596396deddf 100644
--- a/pkgs/tools/security/pass/extensions/default.nix
+++ b/pkgs/tools/security/pass/extensions/default.nix
@@ -13,4 +13,5 @@ in
   pass-update = callPackage ./update.nix { };
   pass-genphrase = callPackage ./genphrase.nix { };
   pass-file = callPackage ./file.nix { };
+  pass-tail = callPackage ./tail.nix { };
 }
diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
new file mode 100644
index 000000000000..40be9d33c029
--- /dev/null
+++ b/pkgs/tools/security/pass/extensions/tail.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+let
+  version = "1.2.0";
+in
+stdenv.mkDerivation {
+  pname = "pass-tail";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "palortoff";
+    repo = "pass-extension-tail";
+    tag = "v${version}";
+    hash = "sha256-RyPXW4Lgx6GdF9j+zEJqKRGxinDwPCmF9WXJ5yW4Pcc=";
+  };
+
+  installFlags = [
+    "PREFIX=$(out)"
+    "BASHCOMPDIR=$(out)/share/bash-completion/completions"
+  ];
+
+  meta = {
+    description = "A pass extension to avoid printing the password to the console";
+    homepage = "https://github.com/palortoff/pass-extension-tail";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ _3442 ];
+    platforms = lib.platforms.unix;
+  };
+}
