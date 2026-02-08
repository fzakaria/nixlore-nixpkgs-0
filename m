From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] kubernetes / kubectl: move env variable(s) into env for structuredAttrs
Date: Sun, 08 Feb 2026 23:38:03 +0000
Message-ID: <488526.patch.ff6a7f493e5e@nixpkgs.nixlore.dev>
In-Reply-To: <488526@nixpkgs.nixlore.dev>
References: <488526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488526/commits/ff6a7f493e5e0f5969e4b17611e64241a1f4fd8e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to do this together to avoid eval complaints:
"error: The `env` attribute set cannot contain any attributes passed to derivation."
---
 pkgs/by-name/ku/kubectl/package.nix    | 2 +-
 pkgs/by-name/ku/kubernetes/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl/package.nix b/pkgs/by-name/ku/kubectl/package.nix
index b446f21cfdd5..a4a76bc4b211 100644
--- a/pkgs/by-name/ku/kubectl/package.nix
+++ b/pkgs/by-name/ku/kubectl/package.nix
@@ -9,7 +9,7 @@ kubernetes.overrideAttrs (_: {
     "convert"
   ];
 
-  WHAT = lib.concatStringsSep " " [
+  env.WHAT = toString [
     "cmd/kubectl"
     "cmd/kubectl-convert"
   ];
diff --git a/pkgs/by-name/ku/kubernetes/package.nix b/pkgs/by-name/ku/kubernetes/package.nix
index 4f3451cbab3d..adcb906fcac5 100644
--- a/pkgs/by-name/ku/kubernetes/package.nix
+++ b/pkgs/by-name/ku/kubernetes/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
 
   patches = [ ./fixup-addonmanager-lib-path.patch ];
 
-  WHAT = lib.concatStringsSep " " components;
+  env.WHAT = toString components;
 
   buildPhase = ''
     runHook preBuild
