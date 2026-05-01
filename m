From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] move-mount-beneath: drop
Date: Fri, 01 May 2026 05:27:39 +0000
Message-ID: <515304.patch.1b284671a225@nixpkgs.nixlore.dev>
In-Reply-To: <515304@nixpkgs.nixlore.dev>
References: <515304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515304/commits/1b284671a2254bf436e98902d8b54f11cc9d26cb
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mo/move-mount-beneath/package.nix | 31 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/mo/move-mount-beneath/package.nix

diff --git a/pkgs/by-name/mo/move-mount-beneath/package.nix b/pkgs/by-name/mo/move-mount-beneath/package.nix
deleted file mode 100644
index 844e37c2978b..000000000000
--- a/pkgs/by-name/mo/move-mount-beneath/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "move-mount-beneath";
-  version = "0-unstable-2025-09-24";
-
-  src = fetchFromGitHub {
-    owner = "brauner";
-    repo = "move-mount-beneath";
-    rev = "f8773d1f99f9cfa2f5bf173e1b1d1b21eb1ee446";
-    hash = "sha256-C7QiClwFTKBcdmGilwZSCAsaVoEDXTO9384Y/47JrPk=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    install -D move-mount $out/bin/move-mount
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Toy binary to illustrate adding a mount beneath an existing mount";
-    mainProgram = "move-mount";
-    homepage = "https://github.com/brauner/move-mount-beneath";
-    license = lib.licenses.mit0;
-    maintainers = with lib.maintainers; [ nikstur ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 469e994257bc..b58e00c39c23 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1412,6 +1412,7 @@ mapAliases {
   moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
+  move-mount-beneath = throw "move-mount-beneath has been removed, it is now superseded by util-linux's mount"; # Added 2026-05-19
   moz-phab = throw "'moz-phab' has been renamed to/replaced by 'mozphab'"; # Converted to throw 2025-10-27
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
   mpc-cli = throw "'mpc-cli' has been renamed to/replaced by 'mpc'"; # Converted to throw 2025-10-27
