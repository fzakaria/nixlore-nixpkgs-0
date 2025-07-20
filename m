From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alertmanager-ntfy: improve documentation about topic option
Date: Sun, 20 Jul 2025 15:11:34 +0000
Message-ID: <426956.patch.0bb151420741@nixpkgs.nixlore.dev>
In-Reply-To: <426956@nixpkgs.nixlore.dev>
References: <426956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426956/commits/0bb15142074125886ed416d61efad15068bb1a94
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cannot be left unset, otherwise the evaluation would fail. However,
it should be treated as secret. Update description to reflect that.
---
 .../services/monitoring/prometheus/alertmanager-ntfy.nix     | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix
index 5237a24406b1..4df6a6010d78 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager-ntfy.nix
@@ -53,6 +53,11 @@ in
               topic = lib.mkOption {
                 type = lib.types.str;
                 description = ''
+                  __Note:__ when using ntfy.sh and other public instances
+                  it is recommended to set this option to an empty string and set the actual topic via
+                  [](#opt-services.prometheus.alertmanager-ntfy.extraConfigFiles) since
+                  the `topic` in `ntfy.sh` is essentially a password.
+
                   The topic to which alerts should be published.
                   Can either be a hardcoded string or a gval expression that evaluates to a string.
                 '';
