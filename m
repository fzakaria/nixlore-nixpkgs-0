From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] multivnc: fix build failure
Date: Sat, 04 Apr 2026 00:11:27 +0000
Message-ID: <506445.patch.037e09f87137@nixpkgs.nixlore.dev>
In-Reply-To: <506445@nixpkgs.nixlore.dev>
References: <506445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506445/commits/037e09f87137826e2ee6d7b8a1793e058bb3e780
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the patch version of libvncserver was removing a patch required to build the
deps as it is using a deprecated cmake version, causing the build to fail
---
 pkgs/by-name/mu/multivnc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
index eab618c1bae0..a3a4f7a85451 100644
--- a/pkgs/by-name/mu/multivnc/package.nix
+++ b/pkgs/by-name/mu/multivnc/package.nix
@@ -34,7 +34,6 @@ let
       rev = "ef3b57438564f2877148a23055f3f0ffce66df11";
       hash = "sha256-Cg96tsi6h1DX4VSsq1B8DTn0GxnBfoZK2nuxeT/+ca0=";
     };
-    patches = [ ];
   };
 
 in
