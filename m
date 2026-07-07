From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: gate libcpuid/libseccomp to what was linked
Date: Tue, 07 Jul 2026 14:09:10 +0000
Message-ID: <539280.patch.5791186957b7@nixpkgs.nixlore.dev>
In-Reply-To: <539280@nixpkgs.nixlore.dev>
References: <539280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539280/commits/5791186957b77333f563d22a8be6439cfc9e4354
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/tools/package-management/lix/default.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 392320cb4d02..27eaefacb031 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -42,6 +42,16 @@ let
     excludes = [ "package.nix" ];
     hash = "sha256-uu/SIG8fgVVWhsGxmszTPHwe4SQtLgbxdShOMKbeg2w=";
   };
+  lixCpuidPatch = fetchpatch2 {
+    name = "lix-2.94-cpuid.patch";
+    url = "https://gerrit.lix.systems/changes/lix~6113/revisions/1/patch?download&raw";
+    hash = "sha256-YyKBNptp8wbOYoHlNqoxZSoFJrKFhm2H7LVvAX9Fnow=";
+  };
+  lixCpuidSeccompPatch = fetchpatch2 {
+    name = "lix-2.95-cpuid-seccomp.patch";
+    url = "https://gerrit.lix.systems/changes/lix~6114/revisions/1/patch?download&raw";
+    hash = "sha256-2J7INu0Ov9bZ/NxelYdlykWcOY1/8PzJXiVXMD1C9JQ=";
+  };
   makeLixScope =
     {
       attrName,
@@ -203,6 +213,7 @@ lib.makeExtensible (
 
         patches = [
           lixMdbookPatch
+          lixCpuidPatch
         ];
       };
     };
@@ -226,6 +237,10 @@ lib.makeExtensible (
           inherit src;
           hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
         };
+
+        patches = [
+          lixCpuidSeccompPatch
+        ];
       };
     };
 
@@ -248,6 +263,10 @@ lib.makeExtensible (
           inherit src;
           hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
         };
+
+        patches = [
+          lixCpuidSeccompPatch
+        ];
       };
     };
 
