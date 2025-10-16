From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] maintainers/scripts/check-hydra-by-maintainer: inform user eval is taking place
Date: Thu, 16 Oct 2025 11:03:49 +0000
Message-ID: <452553.patch.c6589bb292be@nixpkgs.nixlore.dev>
In-Reply-To: <452553@nixpkgs.nixlore.dev>
References: <452553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452553/commits/c6589bb292be65a02dac26e0ffbc23ca097555c9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation to identify packages can take time; print something so the
user knows what's going on and waits.
---
 maintainers/scripts/check-hydra-by-maintainer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/check-hydra-by-maintainer.nix b/maintainers/scripts/check-hydra-by-maintainer.nix
index 5107220820e5..26ef647ed4c9 100644
--- a/maintainers/scripts/check-hydra-by-maintainer.nix
+++ b/maintainers/scripts/check-hydra-by-maintainer.nix
@@ -30,7 +30,7 @@ let
       ) set
     ));
 
-  packages = packagesWith (
+  packages = builtins.trace "evaluating list of packages for maintainer: ${maintainer}" packagesWith (
     name: pkg:
     (
       if builtins.hasAttr "meta" pkg && builtins.hasAttr "maintainers" pkg.meta then
