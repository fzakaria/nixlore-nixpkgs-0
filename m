From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] trickster: use correct GOARCH source
Date: Tue, 10 Nov 2026 17:21:48 +0000
Message-ID: <586267.patch.e77d1be9d3f2@nixpkgs.nixlore.dev>
In-Reply-To: <586267@nixpkgs.nixlore.dev>
References: <586267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586267/commits/e77d1be9d3f2d3b4a223b3c99da898c48cd2aa04
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trickster/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trickster/package.nix b/pkgs/by-name/tr/trickster/package.nix
index f081362273a3..3898acf5c55e 100644
--- a/pkgs/by-name/tr/trickster/package.nix
+++ b/pkgs/by-name/tr/trickster/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   go,
+  stdenv,
   nixosTests,
 }:
 
@@ -31,7 +32,7 @@ buildGoModule rec {
     BuildTime = "1970-01-01T00:00:00+0000";
     GitCommitID = rev;
     GoVersion = "go${go.version}}";
-    GoArch = "${go.GOARCH}";
+    GoArch = "${stdenv.hostPlatform.go.GOARCH}";
   });
 
   # Tests are broken.
