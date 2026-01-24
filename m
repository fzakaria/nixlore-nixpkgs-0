From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare: switch to `pname` / `version`
Date: Sat, 24 Jan 2026 21:58:23 +0000
Message-ID: <483476.patch.4300815e893f@nixpkgs.nixlore.dev>
In-Reply-To: <483476@nixpkgs.nixlore.dev>
References: <483476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483476/commits/4300815e893f95303700b725a6f44a135803a50c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `flare` will disappear from
`repology.org` as it relies on `pname` presence
to identify project name nowadays: it should not
contain version part.
---
 pkgs/by-name/fl/flare/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flare/package.nix b/pkgs/by-name/fl/flare/package.nix
index 97ecef417fa0..40816cf42efd 100644
--- a/pkgs/by-name/fl/flare/package.nix
+++ b/pkgs/by-name/fl/flare/package.nix
@@ -6,7 +6,8 @@
 }:
 
 buildEnv {
-  name = "flare-1.14";
+  pname = "flare";
+  version = "1.14";
 
   paths = [
     (callPackage ./engine.nix { })
