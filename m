From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xournalpp: add update script
Date: Sun, 07 Dec 2025 15:30:28 +0000
Message-ID: <468704.patch.ca40c960a8fd@nixpkgs.nixlore.dev>
In-Reply-To: <468704@nixpkgs.nixlore.dev>
References: <468704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468704/commits/ca40c960a8fd9cb3e689f51b8defc5bb7bc7573a
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xournalpp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xo/xournalpp/package.nix b/pkgs/by-name/xo/xournalpp/package.nix
index 1dcae1afe32e..325a6280db26 100644
--- a/pkgs/by-name/xo/xournalpp/package.nix
+++ b/pkgs/by-name/xo/xournalpp/package.nix
@@ -26,6 +26,7 @@
   # plugins
   withLua ? true,
   lua5_3,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -79,6 +80,8 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
     homepage = "https://xournalpp.github.io/";
