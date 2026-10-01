From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubernetes-helm: Use `--suffix` instead of `--set`
Date: Thu, 01 Oct 2026 12:44:02 +0000
Message-ID: <569016.patch.92ee9936f3a4@nixpkgs.nixlore.dev>
In-Reply-To: <569016@nixpkgs.nixlore.dev>
References: <569016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569016/commits/92ee9936f3a46a348bd9173ef870b85927c65922
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index 031b31ec9df0..c2d80c0af538 100644
--- a/pkgs/applications/networking/cluster/helm/wrapper.nix
+++ b/pkgs/applications/networking/cluster/helm/wrapper.nix
@@ -30,7 +30,7 @@ let
       # extra actions upon
       postBuild = ''
         wrapProgram "$out/bin/helm" \
-          "--set" "HELM_PLUGINS" "$HELM_PLUGINS:${pluginsDir}" ${extraMakeWrapperArgs}
+          "--suffix" "HELM_PLUGINS" ":" "${pluginsDir}" ${extraMakeWrapperArgs}
       '';
       paths = [
         helm
