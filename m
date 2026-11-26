From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: fix nested lists of paths for symlinkJoin
Date: Thu, 26 Nov 2026 13:56:30 +0000
Message-ID: <593647.patch.95a87bd2f84b@nixpkgs.nixlore.dev>
In-Reply-To: <593647@nixpkgs.nixlore.dev>
References: <593647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593647/commits/95a87bd2f84ba91638b9872cb131c602ac5a0c29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index c3983449ff9c..e78418bec345 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -131,7 +131,7 @@ symlinkJoin {
   inherit (mpv-unwrapped) version;
 
   # TODO: don't link all mpv outputs
-  paths = [ mpv-unwrapped.all ];
+  paths = mpv-unwrapped.all;
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
