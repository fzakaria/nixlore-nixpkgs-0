From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubernetes-helm: Append `HELM_PLUGINS` ENV instead of overwriting it
Date: Thu, 01 Oct 2026 12:44:01 +0000
Message-ID: <569016.patch.b8a6ec080fbd@nixpkgs.nixlore.dev>
In-Reply-To: <569016@nixpkgs.nixlore.dev>
References: <569016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569016/commits/b8a6ec080fbd973fda148e429344bc988fb752b6
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
index ab44afb750d5..031b31ec9df0 100644
--- a/pkgs/applications/networking/cluster/helm/wrapper.nix
+++ b/pkgs/applications/networking/cluster/helm/wrapper.nix
@@ -30,7 +30,7 @@ let
       # extra actions upon
       postBuild = ''
         wrapProgram "$out/bin/helm" \
-          "--set" "HELM_PLUGINS" "${pluginsDir}" ${extraMakeWrapperArgs}
+          "--set" "HELM_PLUGINS" "$HELM_PLUGINS:${pluginsDir}" ${extraMakeWrapperArgs}
       '';
       paths = [
         helm
