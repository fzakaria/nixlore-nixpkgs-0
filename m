From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.11.8 -> 1.12.0
Date: Wed, 20 May 2026 07:31:14 +0000
Message-ID: <522163.patch.d51cf1031158@nixpkgs.nixlore.dev>
In-Reply-To: <522163@nixpkgs.nixlore.dev>
References: <522163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522163/commits/d51cf103115836d65c03da0b99a606a12a8e4837
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/opentofu/opentofu/blob/v1.12.0/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix          |  8 +++----
 .../op/opentofu/provider-path-0_15.patch      | 23 ------------------
 .../op/opentofu/provider-path-1_12.patch      | 24 +++++++++++++++++++
 3 files changed, 28 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/op/opentofu/provider-path-0_15.patch
 create mode 100644 pkgs/by-name/op/opentofu/provider-path-1_12.patch

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 4a25b64c5c6c..22afac3969d4 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,16 +16,16 @@
 let
   package = buildGoModule rec {
     pname = "opentofu";
-    version = "1.11.8";
+    version = "1.12.0";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-0lsx+tLo/m7crkRLOtASwLpbjnpghFrsxuwNr2d+7y0=";
+      hash = "sha256-ciT5GOeL+09dnwdrRpFQBAhWVvpSBQQjJKJvNdVqjCw=";
     };
 
-    vendorHash = "sha256-WO5OtKwluks5nuSHJ4NO1+EKhtCrJE9MuMGmu5fYKM4=";
+    vendorHash = "sha256-ZcsZv4MLcrVUNoK/NewfwDWUpMdgxO/f2DkyTjUqCK4=";
     ldflags = [
       "-s"
       "-w"
@@ -34,7 +34,7 @@ let
     ];
 
     nativeBuildInputs = [ installShellFiles ];
-    patches = [ ./provider-path-0_15.patch ];
+    patches = [ ./provider-path-1_12.patch ];
 
     passthru = {
       inherit plugins;
diff --git a/pkgs/by-name/op/opentofu/provider-path-0_15.patch b/pkgs/by-name/op/opentofu/provider-path-0_15.patch
deleted file mode 100644
index 318df9ab69a8..000000000000
--- a/pkgs/by-name/op/opentofu/provider-path-0_15.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff -Naur terraform.old/internal/command/init.go terraform.new/internal/command/init.go
---- terraform.old/internal/command/init.go
-+++ terraform.new/internal/command/init.go
-@@ -3,6 +3,7 @@
- import (
- 	"context"
- 	"fmt"
-+	"os"
- 	"log"
- 	"strings"
- 
-@@ -55,6 +56,11 @@
- 
- 	var diags tfdiags.Diagnostics
- 
-+	val, ok := os.LookupEnv("NIX_TERRAFORM_PLUGIN_DIR")
-+	if ok {
-+		flagPluginPath = append(flagPluginPath, val)
-+	}
-+
- 	if len(flagPluginPath) > 0 {
- 		c.pluginPath = flagPluginPath
- 	}
diff --git a/pkgs/by-name/op/opentofu/provider-path-1_12.patch b/pkgs/by-name/op/opentofu/provider-path-1_12.patch
new file mode 100644
index 000000000000..fa1a86463578
--- /dev/null
+++ b/pkgs/by-name/op/opentofu/provider-path-1_12.patch
@@ -0,0 +1,24 @@
+diff --git a/internal/command/init.go b/internal/command/init.go
+index cd44c899bd..bef2426475 100644
+--- a/internal/command/init.go
++++ b/internal/command/init.go
+@@ -8,6 +8,7 @@ package command
+ import (
+ 	"context"
+ 	"fmt"
++	"os"
+ 	"log"
+ 	"reflect"
+ 	"slices"
+@@ -78,6 +79,11 @@ func (c *InitCommand) Run(rawArgs []string) int {
+ 	// continue to mutate the Meta object state for now.
+ 	c.Meta.input = args.ViewOptions.InputEnabled
+ 
++	val, ok := os.LookupEnv("NIX_TERRAFORM_PLUGIN_DIR")
++	if ok {
++		args.FlagPluginPath = append(args.FlagPluginPath, val)
++	}
++
+ 	if len(args.FlagPluginPath) > 0 {
+ 		c.pluginPath = args.FlagPluginPath
+ 	}
