From: "Jonathan Gopel" <jgopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Fri, 09 Oct 2026 15:19:47 +0000
Message-ID: <572162.patch.ef208fcfd632@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162/commits/ef208fcfd6323f83036d892df2a628d0f24e1ec9
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4fdedf5f0810 the update script decides between a single 'any'
hash and per-platform hashes based on which archives Grafana publishes.
However, the script can only replace the version and hash strings in a
package; it cannot change whether the package's zipHash is a single
string or a per-platform set. When Grafana publishes per-platform
archives for a package with a single zipHash, each per-platform update
overwrites the same string, and the last one (darwin-arm64) wins. The
package keeps fetching the all-platform archive, so it fails to build
with a hash mismatch on every platform.

For example, yesoreyeram-infinity-datasource 4.1.0 was pinned to the
darwin-arm64 hash this way. prometheus, loki, jaeger, tempo, and
grafana-sentry-datasource are in the same situation and would break the
next time the script updates them.

Instead, choose the hash based on the package's own zipHash shape,
which the script can determine from whether its src URL requests a
specific platform. A single zipHash always gets the 'any' hash, which
remains valid for every platform even when Grafana also publishes
per-platform archives. If Grafana stops publishing the archive a
package needs, the update fails instead of writing a wrong hash, and
switching the package's zipHash shape is left as a packaging decision.

Assisted-by: Amp (Claude Opus 5.5 high, GPT-6 Astra xhigh, GPT-5.6 Sol, GLM-5.3)
---
 .../monitoring/grafana/plugins/update-grafana-plugin.sh    | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
index 1e28cab67df2..99520604e6ac 100755
--- a/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
+++ b/pkgs/servers/monitoring/grafana/plugins/update-grafana-plugin.sh
@@ -35,8 +35,11 @@ update() {
     update-source-version $system "grafanaPlugins.${plugin_name}" "$latest_version" "$hash"
 }
 
-if echo "$api_response" | jq -e '.packages | select(length == 1) | .any' > /dev/null; then
-    # the package only contains an "any" package, so there should be only one zipHash.
+src_url="$(nix-instantiate --eval -A "grafanaPlugins.${plugin_name}.src.url")"
+readonly src_url
+
+if [[ "$src_url" != *"?os="* ]]; then
+    # the package has a single zipHash, which must be the hash of the "any" package.
     update "any"
 else
     update "linux-amd64" "x86_64-linux"
