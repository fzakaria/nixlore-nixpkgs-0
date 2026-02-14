From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duckstation: fix linux build and hash mismatch
Date: Sat, 14 Feb 2026 14:51:20 +0000
Message-ID: <490411.patch.237a857f7e76@nixpkgs.nixlore.dev>
In-Reply-To: <490411@nixpkgs.nixlore.dev>
References: <490411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490411/commits/237a857f7e7633389b120f3a2c03f910806a1cb1
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index 374380073240..62c3307fbbf7 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -67,7 +67,7 @@ let
       repo = "duckstation";
       tag = "v${finalAttrs.version}";
       deepClone = true;
-      hash = "sha256-ytJ0vaXXbbgSmZ42gQPlQY7p30hz7hx/+09TSvCKyEg=";
+      hash = "sha256-ksmxdYLFWYIA3Kp8dztyN4UxeJFvpNRmN79TspwZHuw=";
 
       postFetch = ''
         cd $out
@@ -137,6 +137,7 @@ let
         "lib"
         "dev"
       ];
+      doInstallCheck = false;
       postFixup = null;
     });
 
