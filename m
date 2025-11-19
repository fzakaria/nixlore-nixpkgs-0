From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.13.5 -> 1.14.0
Date: Wed, 19 Nov 2025 15:47:44 +0000
Message-ID: <463217.patch.0d6cea7bd359@nixpkgs.nixlore.dev>
In-Reply-To: <463217@nixpkgs.nixlore.dev>
References: <463217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463217/commits/0d6cea7bd359cb68014e59bd4d8c4063b83d3732
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform/default.nix  |  6 +++---
 .../terraform/provider-path-0_15.patch        | 21 ++++++++++---------
 2 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index a1e73f5b8030..15cbf82cbe7e 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -194,9 +194,9 @@ rec {
   mkTerraform = attrs: pluggable (generic attrs);
 
   terraform_1 = mkTerraform {
-    version = "1.13.5";
-    hash = "sha256-F8fpTI6kPrjOM+4N67uBCpsxMLQUR6sXzTr1SYFI9Ww=";
-    vendorHash = "sha256-3skDvOcDlTOv8okiGmaB0bvkoMrQjutGdvpxcradqUk=";
+    version = "1.14.0";
+    hash = "sha256-G9GyrwELOuzQqTMimC+z2GJUjq+c5YJDoE313JSsX5w=";
+    vendorHash = "sha256-T6baxFk5lrmhyeJgcn7s5cF+utaogSQOD9S5omEKTZg=";
     patches = [ ./provider-path-0_15.patch ];
     passthru = {
       inherit plugins;
diff --git a/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch b/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
index 9e46eebd1b4b..c98cb8c2d56f 100644
--- a/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
+++ b/pkgs/applications/networking/cluster/terraform/provider-path-0_15.patch
@@ -1,18 +1,19 @@
-diff -Naur terraform.old/internal/command/init.go terraform.new/internal/command/init.go
---- terraform.old/internal/command/init.go
-+++ terraform.new/internal/command/init.go
-@@ -7,6 +7,7 @@
- 	"context"
+diff -Naur terraform.old/internal/command/init_run.go terraform.new/internal/command/init_run.go
+--- terraform.old/internal/command/init_run.go
++++ terraform.new/internal/command/init_run.go
+@@ -6,6 +6,7 @@
+ import (
  	"errors"
  	"fmt"
 +	"os"
- 	"log"
- 	"reflect"
- 	"sort"
-@@ -79,6 +80,11 @@
+ 	"strings"
+ 
+ 	"github.com/hashicorp/hcl/v2"
+@@ -76,6 +77,11 @@
+ 	if c.forceInitCopy {
  		c.migrateState = true
  	}
-
+ 
 +	val, ok := os.LookupEnv("NIX_TERRAFORM_PLUGIN_DIR")
 +	if ok {
 +		initArgs.PluginPath = append(initArgs.PluginPath, val)
