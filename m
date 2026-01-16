From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] templ: enable auto-update with nix-update
Date: Fri, 16 Jan 2026 18:53:57 +0000
Message-ID: <480784.patch.8db1d486dd24@nixpkgs.nixlore.dev>
In-Reply-To: <480784@nixpkgs.nixlore.dev>
References: <480784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480784/commits/8db1d486dd2468581901c3ad5812061785d52b4d
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/templ/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/templ/package.nix b/pkgs/by-name/te/templ/package.nix
index e15296288815..e6f7970c4567 100644
--- a/pkgs/by-name/te/templ/package.nix
+++ b/pkgs/by-name/te/templ/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -27,6 +28,8 @@ buildGoModule rec {
     "-extldflags -static"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Language for writing HTML user interfaces in Go";
     homepage = "https://github.com/a-h/templ";
