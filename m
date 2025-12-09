From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libykclient: drop
Date: Tue, 09 Dec 2025 09:36:23 +0000
Message-ID: <469246.patch.48a1c082f84d@nixpkgs.nixlore.dev>
In-Reply-To: <469246@nixpkgs.nixlore.dev>
References: <469246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469246/commits/48a1c082f84d83139dfcd2975b10bc956e5e5001
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libykclient/package.nix | 35 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/li/libykclient/package.nix

diff --git a/pkgs/by-name/li/libykclient/package.nix b/pkgs/by-name/li/libykclient/package.nix
deleted file mode 100644
index a35a5a92a490..000000000000
--- a/pkgs/by-name/li/libykclient/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  help2man,
-  curl,
-}:
-
-stdenv.mkDerivation {
-  pname = "libykclient";
-  version = "unstable-2019-03-18";
-  src = fetchFromGitHub {
-    owner = "Yubico";
-    repo = "yubico-c-client";
-    rev = "ad9eda6aac4c3f81784607c30b971f4a050b5c2e";
-    sha256 = "01b19jgv2lypih6lhw9yjjsfl8q1ahl955vhr2ai8ccshh0050yj";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    help2man
-  ];
-  buildInputs = [ curl ];
-
-  meta = with lib; {
-    description = "Yubikey C client library";
-    mainProgram = "ykclient";
-    homepage = "https://developers.yubico.com/yubico-c-client";
-    license = licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8b865d81c1aa..22f91540ac9c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -867,6 +867,7 @@ mapAliases {
   libuinputplus = throw "'libuinputplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
   libviper = throw "'libviper' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   libwnck3 = throw "'libwnck3' has been renamed to/replaced by 'libwnck'"; # Converted to throw 2025-10-27
+  libykclient = throw "'libykclient' has been removed as it has been deprecated by Yubico."; # Added 2025-12-09
   lightdm_gtk_greeter = throw "'lightdm_gtk_greeter' has been renamed to/replaced by 'lightdm-gtk-greeter'"; # Converted to throw 2025-10-27
   lightly-boehs = throw "'lightly-boehs' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lightly-qt = throw "'lightly-qt' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
