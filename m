From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: Add Java crypto module for ECC HTTPS
Date: Fri, 28 Nov 2025 16:39:05 +0000
Message-ID: <465985.patch.b972b0884ab4@nixpkgs.nixlore.dev>
In-Reply-To: <465985@nixpkgs.nixlore.dev>
References: <465985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465985/commits/b972b0884ab461df84ee75a003ea577c86acd7c9
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the Java crypto module so SSL/HTTPS connections using elliptic curves
succeed. Without elliptic-curve support, those connections fail during
download.
---
 pkgs/by-name/le/lemminx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
index 3bb5229cdfab..db8204322470 100644
--- a/pkgs/by-name/le/lemminx/package.nix
+++ b/pkgs/by-name/le/lemminx/package.nix
@@ -19,6 +19,7 @@ let
       "java.base"
       "java.logging"
       "java.xml"
+      "jdk.crypto.ec"
     ];
     jdk = jdk_headless;
   };
