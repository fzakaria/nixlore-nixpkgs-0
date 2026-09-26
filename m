From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use toLower on CPE product field
Date: Sat, 26 Sep 2026 20:02:10 +0000
Message-ID: <567232.patch.033b03871d23@nixpkgs.nixlore.dev>
In-Reply-To: <567232@nixpkgs.nixlore.dev>
References: <567232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567232/commits/033b03871d23ef4e0c9ce4300020a0928766f729
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CPEs are defined as case-sensitive, yet they almost always use lowercase in the real world.
Using the package name as-is causes issues on things such as `SDL2_image`,
where the CPE product field should actually just be `sdl2_image`.

The alternative to doing `toLower` here is to `// { product = "sdl2_image"}`,
which is fine and works, but I believe this generalization to be a slightly
less incorrect default. Capital letters in package names in nixpkgs are
deprecated anyways, i suspect this actually impacts very few packages.
---
 pkgs/stdenv/generic/check-meta.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 724e8b8ccac4..2ead64d011ee 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -23,6 +23,7 @@ let
     optional
     optionalString
     seq
+    toLower
     unsafeGetAttrPos
     warn
     all
@@ -537,7 +538,7 @@ let
           defaultCPEParts = {
             part = "a";
             #vendor = null;
-            ${if attrs.pname or null != null then "product" else null} = attrs.pname;
+            ${if attrs.pname or null != null then "product" else null} = toLower attrs.pname;
             #version = null;
             #update = null;
             edition = "*";
