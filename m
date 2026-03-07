From: "snehasish" <snehasishcodes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/be/better-screenshots/package.nix
Date: Sat, 07 Mar 2026 18:11:40 +0000
Message-ID: <497659.patch.f194eab6379e@nixpkgs.nixlore.dev>
In-Reply-To: <497659@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659/commits/f194eab6379e627495ce066ead7a3820f9ff80e3
X-GitHub-Login: snhsish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/be/better-screenshots/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
index df4408e533d0..f2b195833055 100644
--- a/pkgs/by-name/be/better-screenshots/package.nix
+++ b/pkgs/by-name/be/better-screenshots/package.nix
@@ -27,7 +27,10 @@ python3Packages.buildPythonApplication rec {
   ];
 
   doCheck = false;
-
+  postInstall = ''
+    wrapProgram $out/bin/better-screenshots \
+      --prefix PATH : "${lib.makeBinPath [ grim slurp wl-clipboard ]}"
+  '';
   meta = {
     description = "Screenshot tool with image and background customizations plus configurable cloud uploads.";
     mainProgram = "better-screenshots";
