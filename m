From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xournalpp: add update script
Date: Sun, 14 Dec 2025 17:42:31 +0000
Message-ID: <470799.patch.680bf1191eb6@nixpkgs.nixlore.dev>
In-Reply-To: <470799@nixpkgs.nixlore.dev>
References: <470799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470799/commits/680bf1191eb62e8172182f6f7010ae20bb5d0db0
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca40c960a8fd9cb3e689f51b8defc5bb7bc7573a)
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
