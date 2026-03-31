From: "Mel" <mel@rnrd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] datadog-agent: include data directories from integrations into configuration
Date: Tue, 31 Mar 2026 05:37:40 +0000
Message-ID: <505193.patch.fa15e2395db6@nixpkgs.nixlore.dev>
In-Reply-To: <505193@nixpkgs.nixlore.dev>
References: <505193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505193/commits/fa15e2395db6c95b7591fb5de4b72dea7cdaf198
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this change datadog-agent exposed a bare configuration directory,
which would then be populated with the user's check configurations in each
integration configuration folder. The meant that behavior in integrations
which relied on the data files existing did not work.
Now adding the data files in the package, we can include them in the final
configuration directory, which will allow integrations like SNMP use profiles
for auto-discovering network devices, for example.

Signed-off-by: Mel <mel@rnrd.eu>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4819d8953ad9..728424343fcc 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -108,6 +108,19 @@ buildGoModule rec {
     mkdir -p $out/${python.sitePackages} $out/share/datadog-agent
     cp -R --no-preserve=mode $src/cmd/agent/dist/conf.d $out/share/datadog-agent
     rm -rf $out/share/datadog-agent/conf.d/{apm.yaml.default,process_agent.yaml.default,winproc.d,agentcrashdetect.d,myapp.d}
+
+    # install integration data directories (default configs, profiles)
+    # some integrations have behavior which depends on the data directory contents,
+    # such as the snmp integration, which defines profiles for various devices in
+    # it's data directory, without which the user will not be able to choose device
+    # profiles, or use auto-discovery.
+    for dataDir in ${python}/${python.sitePackages}/datadog_checks/*/data; do
+      [ -d "$dataDir" ] || continue
+      integrationName=$(basename "$(dirname "$dataDir")")
+      mkdir -p $out/share/datadog-agent/conf.d/$integrationName.d
+      cp -rT --no-preserve=mode "$dataDir" $out/share/datadog-agent/conf.d/$integrationName.d/
+    done
+
     cp -R $src/cmd/agent/dist/{checks,utils,config.py} $out/${python.sitePackages}
 
     wrapProgram "$out/bin/agent" \
