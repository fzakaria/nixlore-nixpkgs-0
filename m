From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntax: unbreak on Linux
Date: Thu, 13 Nov 2025 12:53:15 +0000
Message-ID: <461232.patch.00c76aafb398@nixpkgs.nixlore.dev>
In-Reply-To: <461232@nixpkgs.nixlore.dev>
References: <461232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461232/commits/00c76aafb398c9d76ae639c17e0ca846650524cb
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntax/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sy/syntax/package.nix b/pkgs/by-name/sy/syntax/package.nix
index 8dffc4b6ed9e..9ba12dfae705 100644
--- a/pkgs/by-name/sy/syntax/package.nix
+++ b/pkgs/by-name/sy/syntax/package.nix
@@ -18,6 +18,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-jZwbRGGg4tek6Jr+V7/SceJlsbIv7jFWQ+qa+fnChTw=";
 
+  dontCheckForBrokenSymlinks = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
