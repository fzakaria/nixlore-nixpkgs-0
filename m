From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/prometheus-exporters/tailscale: unbreak
Date: Sun, 08 Nov 2026 19:14:28 +0000
Message-ID: <585060.patch.b4ed66e68bfb@nixpkgs.nixlore.dev>
In-Reply-To: <585060@nixpkgs.nixlore.dev>
References: <585060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585060/commits/b4ed66e68bfbf63784a0ac712da0ac5663436cad
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update patch applied to the tailscale exporter to work with the latest
version of the software.
---
 nixos/tests/prometheus-exporters.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 431c82c2e71a..1742d6654d1f 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -2024,13 +2024,13 @@ let
               # testing the NixOS module.
               (pkgs.writeText "allow-running-without-credentials" ''
                 diff --git a/cmd/tailscale-exporter/root.go b/cmd/tailscale-exporter/root.go
-                index 14089f9..2bb9a25 100644
+                index 6a72cc0..cf923dc 100644
                 --- a/cmd/tailscale-exporter/root.go
                 +++ b/cmd/tailscale-exporter/root.go
-                @@ -162,13 +162,6 @@ func runExporter(cmd *cobra.Command, args []string) error {
-                ''\t''\t}
+                @@ -178,13 +178,6 @@ func runExporter(cmd *cobra.Command, args []string) error {
 
                 ''\t''\thttpClient := oauthConfig.Client(context.Background())
+                ''\t''\thttpClient.Transport = newRetryTransport(httpClient.Transport)
                 -''\t''\ttoken, err := oauthConfig.Token(context.Background())
                 -''\t''\tif err != nil {
                 -''\t''\t''\treturn fmt.Errorf("failed to obtain OAuth token: %w", err)
