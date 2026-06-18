From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: Apply upstream patch to raise functional2 test timeout
Date: Thu, 18 Jun 2026 13:54:07 +0000
Message-ID: <532989.patch.6aa6fdd354e7@nixpkgs.nixlore.dev>
In-Reply-To: <532989@nixpkgs.nixlore.dev>
References: <532989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532989/commits/6aa6fdd354e70644eba00babb3e5f1aafbc231e6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index b5ae38f161d3..cb3b991b3ccc 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -42,6 +42,12 @@ let
     excludes = [ "package.nix" ];
     hash = "sha256-uu/SIG8fgVVWhsGxmszTPHwe4SQtLgbxdShOMKbeg2w=";
   };
+
+  lixFunctional2TimeoutPatch = fetchpatch {
+    name = "lix-f2-increase-timeouts-and-max-worker-count.patch";
+    url = "https://git.lix.systems/lix-project/lix/commit/c6d22874d6dffc9646279601ad546c1d78d9a409.patch";
+    hash = "sha256-V6Q9XFsdla/OPwGPvAkb8mBisdfQbkaNKqpCfL3Tk4U=";
+  };
   makeLixScope =
     {
       attrName,
@@ -226,6 +232,10 @@ lib.makeExtensible (
           inherit src;
           hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
         };
+
+        patches = [
+          lixFunctional2TimeoutPatch
+        ];
       };
     };
 
