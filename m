From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nh-unwrapped: modernize
Date: Wed, 29 Jul 2026 21:05:28 +0000
Message-ID: <547207.patch.6eb8e843a03a@nixpkgs.nixlore.dev>
In-Reply-To: <547207@nixpkgs.nixlore.dev>
References: <547207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547207/commits/6eb8e843a03ae1c002ac5cf4abd87d46ad779195
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictDeps is enabled by default for the rust builder.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 2d21feef0e91d02453178a00cb5de9faace0396a)
---
 pkgs/by-name/nh/nh-unwrapped/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nh/nh-unwrapped/package.nix b/pkgs/by-name/nh/nh-unwrapped/package.nix
index eeefcd363143..1554b07fd583 100644
--- a/pkgs/by-name/nh/nh-unwrapped/package.nix
+++ b/pkgs/by-name/nh/nh-unwrapped/package.nix
@@ -12,6 +12,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh-unwrapped";
   version = "4.4.2";
+
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nh";
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-6wwzxJNcArC4i1vH3xJlT9wVUw7vQ+q1u11h3tRu/X4=";
   };
 
-  strictDeps = true;
+  __structuredAttrs = true;
 
   cargoBuildFlags = [
     "-p"
