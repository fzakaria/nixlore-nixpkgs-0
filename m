From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] check-meta: use ? instead of `or` for isMarkedInsecure
Date: Mon, 03 Aug 2026 18:46:38 +0000
Message-ID: <548898.patch.c3481d9ef911@nixpkgs.nixlore.dev>
In-Reply-To: <548898@nixpkgs.nixlore.dev>
References: <548898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548898/commits/c3481d9ef911cdcca835a8bde17332d4b19c7c2a
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is almost always not defined, so we can avoid needing to perform
the equality check on the singleton lists.
---
 pkgs/stdenv/generic/check-meta.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index c9d3d1813904..51270364fdb6 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -139,7 +139,8 @@ let
       pkg ? meta.platforms && !(anyHostPlatform pkg.meta.platforms)
       || pkg ? meta.badPlatforms && anyHostPlatform pkg.meta.badPlatforms;
 
-  isMarkedInsecure = attrs: (attrs.meta.knownVulnerabilities or [ ]) != [ ];
+  isMarkedInsecure =
+    attrs: attrs ? meta.knownVulnerabilities && attrs.meta.knownVulnerabilities != [ ];
 
   # Allow granular checks to allow only some unfree packages
   # Example:
