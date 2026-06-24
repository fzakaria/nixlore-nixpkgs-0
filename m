From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meta.problems: detect stringy licenses
Date: Wed, 24 Jun 2026 17:26:24 +0000
Message-ID: <535025.patch.8c4958d578d2@nixpkgs.nixlore.dev>
In-Reply-To: <535025@nixpkgs.nixlore.dev>
References: <535025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535025/commits/8c4958d578d2399cd5b956d1c25b9781e3b410c6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/problems.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index a60a9632194c..aa6966c0b41c 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -28,6 +28,7 @@ rec {
     optionalAttrs
     pipe
     isString
+    isList
     filterAttrs
     mapAttrs
     partition
@@ -133,6 +134,14 @@ rec {
           attrs: attrs ? meta.broken && attrs.meta.broken;
       value.message = "This package is broken.";
     }
+    {
+      kindName = "stringy-license";
+      condition =
+        config: attrs:
+        (attrs ? meta.license)
+        && (isString attrs.meta.license || (isList attrs.meta.license && any isString attrs.meta.license));
+      value.message = "This package has a stringy license.";
+    }
   ];
 
   genAutomaticProblems =
