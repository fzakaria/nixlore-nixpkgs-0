From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] docling-serve: use overrideAttrs
Date: Mon, 09 Mar 2026 20:38:06 +0000
Message-ID: <498346.patch.4144295dc704@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/4144295dc704975c6dbb9e48e2154a516ef1edb7
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docling-serve/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/docling-serve/package.nix b/pkgs/by-name/do/docling-serve/package.nix
index 38fee14abdcc..266cc40a77c4 100644
--- a/pkgs/by-name/do/docling-serve/package.nix
+++ b/pkgs/by-name/do/docling-serve/package.nix
@@ -16,9 +16,11 @@
       withCPU
       ;
   }
-))
-// {
-  passthru.tests = {
-    docling-serve = nixosTests.docling-serve;
-  };
-}
+)).overrideAttrs
+  (old: {
+    passthru = old.passthru or { } // {
+      tests = old.passthru.tests or { } // {
+        inherit (nixosTests) docling-serve;
+      };
+    };
+  })
