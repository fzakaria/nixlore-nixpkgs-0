From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netbird-combined: add patch for declarative dex oidc provider
Date: Wed, 26 Aug 2026 13:30:58 +0000
Message-ID: <556734.patch.9de2135fccf5@nixpkgs.nixlore.dev>
In-Reply-To: <556734@nixpkgs.nixlore.dev>
References: <556734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556734/commits/9de2135fccf542d2713ce104f107b6d2d4353110
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/auth-dex-config.patch | 28 +++++++++++++++++++
 pkgs/by-name/ne/netbird/package.nix           |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbird/auth-dex-config.patch

diff --git a/pkgs/by-name/ne/netbird/auth-dex-config.patch b/pkgs/by-name/ne/netbird/auth-dex-config.patch
new file mode 100644
index 000000000000..24eaedb66086
--- /dev/null
+++ b/pkgs/by-name/ne/netbird/auth-dex-config.patch
@@ -0,0 +1,28 @@
+diff --git i/combined/cmd/config.go w/combined/cmd/config.go
+index 890c86876..736ab6cd6 100644
+--- i/combined/cmd/config.go
++++ w/combined/cmd/config.go
+@@ -13,6 +13,7 @@ import (
+ 	log "github.com/sirupsen/logrus"
+ 	"gopkg.in/yaml.v3"
+ 
++	"github.com/netbirdio/netbird/idp/dex"
+ 	"github.com/netbirdio/netbird/management/server/idp"
+ 	"github.com/netbirdio/netbird/management/server/types"
+ 	"github.com/netbirdio/netbird/util"
+@@ -155,6 +156,7 @@ type AuthConfig struct {
+ 	Owner                           *AuthOwnerConfig  `yaml:"owner,omitempty"`
+ 	DashboardPostLogoutRedirectURIs []string          `yaml:"dashboardPostLogoutRedirectURIs"`
+ 	GrantTypes                      []string          `yaml:"grantTypes"`
++	StaticConnectors                []dex.Connector   `yaml:"staticConnectors"`
+ }
+ 
+ // AuthStorageConfig contains auth storage settings
+@@ -628,6 +630,7 @@ func (c *CombinedConfig) buildEmbeddedIdPConfig(mgmt ManagementConfig) (*idp.Emb
+ 		CLIRedirectURIs:                 mgmt.Auth.CLIRedirectURIs,
+ 		DashboardPostLogoutRedirectURIs: mgmt.Auth.DashboardPostLogoutRedirectURIs,
+ 		GrantTypes:                      mgmt.Auth.GrantTypes,
++		StaticConnectors:                mgmt.Auth.StaticConnectors,
+ 	}
+ 
+ 	if mgmt.Auth.Owner != nil && mgmt.Auth.Owner.Email != "" {
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 23edf5f03fdc..4fde24ec79eb 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -89,6 +89,10 @@ buildGoModule (finalAttrs: {
     hash = "sha256-uGyo2J/3berl6yBCs+Qy0mXKMZNRM8o6gclBeiDxon8=";
   };
 
+  patches = lib.optionals (componentName == "combined") [
+    ./auth-dex-config.patch
+  ];
+
   overrideModAttrs = final: prev: {
     # override output name so that we don't download the same modules every time
     # for every component of the monorepo
