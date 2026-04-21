From: "Chris" <chris@echoz.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ingress2gateway: 0.5.0 -> 1.0.0
Date: Tue, 21 Apr 2026 16:43:59 +0000
Message-ID: <512138.patch.8a6853bc7435@nixpkgs.nixlore.dev>
In-Reply-To: <512138@nixpkgs.nixlore.dev>
References: <512138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512138/commits/8a6853bc7435515119f1edf29d37dd91d1f778c1
X-GitHub-Login: echozio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ingress2gateway/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/ingress2gateway/package.nix b/pkgs/by-name/in/ingress2gateway/package.nix
index 71d79502c89a..917b1bef2665 100644
--- a/pkgs/by-name/in/ingress2gateway/package.nix
+++ b/pkgs/by-name/in/ingress2gateway/package.nix
@@ -6,22 +6,26 @@
 
 buildGoModule (finalAttrs: {
   pname = "ingress2gateway";
-  version = "0.5.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "ingress2gateway";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pX/4WFqYkBPnaEki3q3CahBCePUvKQzVulT+oMtUXQc=";
+    hash = "sha256-rnSkJMME0BOQYlMv8tN8CywivVOwEek6eJ46jHY7ho0=";
   };
 
-  vendorHash = "sha256-NlQbjKU5EoNY70ziDs98394LSxSIyTGsGgP1S22ynDA=";
+  vendorHash = "sha256-9YV4T7sDhb/1ZgpjrIm4AWFx1OoZbY9u3jpGlCM4edc=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X"
+    "github.com/kubernetes-sigs/ingress2gateway/pkg/i2gw.Version=v${finalAttrs.version}"
   ];
 
+  excludedPackages = [ "e2e" ];
+
   meta = {
     description = "Convert Ingress resources to Gateway API resources";
     homepage = "https://github.com/kubernetes-sigs/ingress2gateway";
