From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trinity: fix build
Date: Thu, 17 Jul 2025 03:28:27 +0000
Message-ID: <425983.patch.991069477723@nixpkgs.nixlore.dev>
In-Reply-To: <425983@nixpkgs.nixlore.dev>
References: <425983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425983/commits/99106947772392bf4755e560e15fa706e3664499
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trinity/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index ba745c5252dd..b99895bcbe51 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs scripts
   '';
 
+  # https://salsa.debian.org/debian/trinity/-/merge_requests/2
+  env.NIX_CFLAGS_COMPILE = "-fomit-frame-pointer";
+
   enableParallelBuilding = true;
 
   installFlags = [ "DESTDIR=$(out)" ];
