From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yubico-pam: drop
Date: Tue, 09 Dec 2025 09:36:22 +0000
Message-ID: <469246.patch.1edaa6f7897c@nixpkgs.nixlore.dev>
In-Reply-To: <469246@nixpkgs.nixlore.dev>
References: <469246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469246/commits/1edaa6f7897c37f10aced6da86fc1b78becd26fc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubico-pam/package.nix | 47 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/yu/yubico-pam/package.nix

diff --git a/pkgs/by-name/yu/yubico-pam/package.nix b/pkgs/by-name/yu/yubico-pam/package.nix
deleted file mode 100644
index 482b27fdebe9..000000000000
--- a/pkgs/by-name/yu/yubico-pam/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  asciidoc,
-  libxslt,
-  docbook_xsl,
-  pam,
-  yubikey-personalization,
-  libyubikey,
-  libykclient,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yubico-pam";
-  version = "2.27";
-  src = fetchFromGitHub {
-    owner = "Yubico";
-    repo = "yubico-pam";
-    rev = version;
-    sha256 = "0hb773zlf11xz4bwmsqv2mq5d4aq2g0crdr5cp9xwc4ivi5gd4kg";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    asciidoc
-    libxslt
-    docbook_xsl
-  ];
-  buildInputs = [
-    pam
-    yubikey-personalization
-    libyubikey
-    libykclient
-  ];
-
-  meta = with lib; {
-    description = "Yubico PAM module";
-    mainProgram = "ykpamcfg";
-    homepage = "https://developers.yubico.com/yubico-pam";
-    license = licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 62fd46aed46c..8b865d81c1aa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1708,6 +1708,7 @@ mapAliases {
   yaml-cpp_0_3 = throw "yaml-cpp_0_3 has been removed, as it was unused"; # Added 2025-09-16
   yamlpath = throw "'yamlpath' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
+  yubico-pam = throw "'yubico-pam' has been removed as it has been deprecated by Yubico. Consider using 'pam_u2f' instead."; # Added 2025-12-09
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
