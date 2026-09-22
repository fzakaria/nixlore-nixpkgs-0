From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jan: remove `cudatoolkit`
Date: Tue, 22 Sep 2026 06:19:53 +0000
Message-ID: <565737.patch.5d259cce34e0@nixpkgs.nixlore.dev>
In-Reply-To: <565737@nixpkgs.nixlore.dev>
References: <565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565737/commits/5d259cce34e02c4e10f975fee71a332a470433fe
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ja/jan/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 3ed40c0ee227..41dd49280fa2 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -55,9 +55,12 @@ let
 
     extraPkgs =
       pkgs:
-      lib.optionals cudaSupport [
-        cudaPackages.cudatoolkit
-      ];
+      lib.optionals cudaSupport (
+        with cudaPackages;
+        [
+          cuda_cudart
+        ]
+      );
 
     inherit passthru meta;
   };
