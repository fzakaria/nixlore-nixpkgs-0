From: "Mel" <mel@rnrd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: include integration python modules into agent python path
Date: Tue, 31 Mar 2026 04:58:07 +0000
Message-ID: <505185.patch.95a7cc6b4b41@nixpkgs.nixlore.dev>
In-Reply-To: <505185@nixpkgs.nixlore.dev>
References: <505185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505185/commits/95a7cc6b4b41996a947b76c5c72170a2bae28ad0
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mel <mel@rnrd.eu>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4819d8953ad9..4b9a041c9a2a 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -111,7 +111,7 @@ buildGoModule rec {
     cp -R $src/cmd/agent/dist/{checks,utils,config.py} $out/${python.sitePackages}
 
     wrapProgram "$out/bin/agent" \
-      --set PYTHONPATH "$out/${python.sitePackages}"''
+      --set PYTHONPATH "${python}/${python.sitePackages}:$out/${python.sitePackages}"''
   + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
        (lib.getLib systemd)
