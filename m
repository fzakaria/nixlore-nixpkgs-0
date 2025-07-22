From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espanso-wayland: fix eval on darwin
Date: Tue, 22 Jul 2025 06:23:50 +0000
Message-ID: <427353.patch.98c52009e1a3@nixpkgs.nixlore.dev>
In-Reply-To: <427353@nixpkgs.nixlore.dev>
References: <427353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427353/commits/98c52009e1a31af8515be3ad78647bdfd6485622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no support for wayland on darwin, just make
`espanso-wayland` the same as `espanso` on that platform.

That's better than throwing an assertion error, which breaks CI (or
requires ugly workarounds, which we want to get rid of).

(cherry picked from commit d4d9b88078b0c10cc18618a0998ea9566fbed408)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d2bca1ca895..6e127aa83b91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2173,7 +2173,7 @@ with pkgs;
 
   espanso-wayland = espanso.override {
     x11Support = false;
-    waylandSupport = true;
+    waylandSupport = !stdenv.hostPlatform.isDarwin;
   };
 
   fastly = callPackage ../misc/fastly {
