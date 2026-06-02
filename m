From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprspace: 0.13.1 -> 0.14.0
Date: Tue, 02 Jun 2026 17:20:25 +0000
Message-ID: <527217.patch.260e81109021@nixpkgs.nixlore.dev>
In-Reply-To: <527217@nixpkgs.nixlore.dev>
References: <527217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527217/commits/260e811090217f878cfc3a8d1efb2e9c32a9195d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprspace/config_generated.go | 8 ++++++++
 pkgs/by-name/hy/hyprspace/package.nix         | 6 +++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprspace/config_generated.go b/pkgs/by-name/hy/hyprspace/config_generated.go
index 8da04a859018..0a95013aa012 100644
--- a/pkgs/by-name/hy/hyprspace/config_generated.go
+++ b/pkgs/by-name/hy/hyprspace/config_generated.go
@@ -6,6 +6,11 @@ import "encoding/json"
 import "fmt"
 
 type Config struct {
+	// Whether to enable filtering of private/link-local addresses from peer
+	// discovery. When enabled, the node will not attempt to connect to RFC1918,
+	// link-local, or loopback addresses advertised by other peers.
+	FilterPrivateAddresses bool `json:"filterPrivateAddresses,omitempty"`
+
 	// List of addresses to listen on for libp2p traffic.
 	ListenAddresses []string `json:"listenAddresses,omitempty"`
 
@@ -135,6 +140,9 @@ func (j *Config) UnmarshalJSON(value []byte) error {
 	if err := json.Unmarshal(value, &plain); err != nil {
 		return err
 	}
+	if v, ok := raw["filterPrivateAddresses"]; !ok || v == nil {
+		plain.FilterPrivateAddresses = false
+	}
 	if v, ok := raw["listenAddresses"]; !ok || v == nil {
 		plain.ListenAddresses = []string{
 			"/ip4/0.0.0.0/tcp/8001",
diff --git a/pkgs/by-name/hy/hyprspace/package.nix b/pkgs/by-name/hy/hyprspace/package.nix
index efefaeb3bc27..012a79ddd00d 100644
--- a/pkgs/by-name/hy/hyprspace/package.nix
+++ b/pkgs/by-name/hy/hyprspace/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprspace";
-  version = "0.13.1";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "hyprspace";
     repo = "hyprspace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AsOgnnYZRoB/t2XwrTMD8XIHoy/bl6bqUvIT5e02uNo=";
+    hash = "sha256-d8sCs81Va/RQL8k+6GIMp9z0C0AmWEhvZSijRKyVBC0=";
   };
 
   env.CGO_ENABLED = "0";
 
-  vendorHash = "sha256-m7asItMMFm/lHNl4nemvuMU0mn69kTrC1XK4rUCOor4=";
+  vendorHash = "sha256-O604bzvz6QjDdM9hK4gya3vOjlki4ZaohY363mi3Of4=";
 
   ldflags = [
     "-s"
