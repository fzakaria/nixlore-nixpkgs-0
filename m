From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/30] rPackages.immunotation: clean up patches
Date: Wed, 12 Aug 2026 22:46:15 +0000
Message-ID: <552051.patch.375523bb1a7d@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/375523bb1a7d8dc34685ddfc9f49fb51649b7124
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        | 18 ++++++--------
 .../r-modules/patches/immunotation.patch      | 24 ++++++++-----------
 2 files changed, 17 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 59cb5732f850..d37e9dfeab0c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2524,17 +2524,13 @@ let
         };
       in
       old.immunotation.overrideAttrs (attrs: {
-        patches = [ ./patches/immunotation.patch ];
-        postPatch = ''
-          substituteInPlace "R/external_resources_input.R" --replace-fail \
-            "nix-NetMHCpan-4.1-allele-list" ${MHC41alleleList}
-
-          substituteInPlace "R/external_resources_input.R" --replace-fail \
-            "nix-NETMHCIIpan-4.0-alleles-name-list" ${MHCII40alleleList}
-
-          substituteInPlace "R/AFND_interface.R" --replace-fail \
-            "nix-valid-geographics" ${validGeographics}
-        '';
+        patches = [
+          (pkgs.replaceVars ./patches/immunotation.patch {
+            "mhc41_allele_list" = MHC41alleleList;
+            "mhcii40_alleles_name_list" = MHCII40alleleList;
+            "valid_geographics" = validGeographics;
+          })
+        ];
       });
 
     iscream = old.iscream.overrideAttrs (attrs: {
diff --git a/pkgs/development/r-modules/patches/immunotation.patch b/pkgs/development/r-modules/patches/immunotation.patch
index 2019e8e50a02..5ac50974f9d1 100644
--- a/pkgs/development/r-modules/patches/immunotation.patch
+++ b/pkgs/development/r-modules/patches/immunotation.patch
@@ -2,38 +2,34 @@ diff --git a/R/AFND_interface.R b/R/AFND_interface.R
 index b62e8e0..0f22d85 100644
 --- a/R/AFND_interface.R
 +++ b/R/AFND_interface.R
-@@ -244,9 +244,9 @@ check_population <- function(hla_population) {
+@@ -244,8 +244,8 @@ check_population <- function(hla_population) {
  #' @return list of valid countries, regions and ethnic origin
  #' @keywords internal
  get_valid_geographics <- function() {
 -    url <- "http://www.allelefrequencies.net/hla6006a.asp?"
 -    html_input <- getURL(url, read_method = "html")
--    
 +    # http://www.allelefrequencies.net/hla6006a.asp?
-+    html_input <- xml2::read_html("nix-valid-geographics")
-+      
++    html_input <- xml2::read_html("@valid_geographics@")
+     
      rvest_tables <- rvest::html_table(html_input, fill = TRUE)
      
-     # country
 diff --git a/R/external_resources_input.R b/R/external_resources_input.R
 index c4b1dc1..8fc5881 100644
 --- a/R/external_resources_input.R
 +++ b/R/external_resources_input.R
-@@ -74,16 +74,17 @@ getURL <- function(URL, N.TRIES=2L,
+@@ -74,16 +74,16 @@ getURL <- function(URL, N.TRIES=2L,
  # MHC I
  # netmhcI_input_template is an internal variable containing list of valid 
  # NetMHCpan input alleles
 -netmhcI_input_template <- getURL(
 -    URL="https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list",
 -    read_method = "delim", delim = "\t",
--    col_names = c("netmhc_input", "hla_chain_name", "HLA_gene"))
 +netmhcI_input_template <- readr::read_delim(
-+        # https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list
-+	"nix-NetMHCpan-4.1-allele-list",
-+	delim = "\t",
-+	skip = 0,
-+        col_names = c("netmhc_input", "hla_chain_name", "HLA_gene")
-+    )
++    # https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list
++    "@mhc41_allele_list@",
++    delim = "\t",
++    skip = 0,
+     col_names = c("netmhc_input", "hla_chain_name", "HLA_gene"))
  
  # MHC II
 -lines <- getURL(
@@ -41,7 +37,7 @@ index c4b1dc1..8fc5881 100644
 -    "NetMHCIIpan-4.0/alleles_name.list"),
 -    read_method = "lines")
 +# https://services.healthtech.dtu.dk/services/NetMHCIIpan-4.0/alleles_name.list
-+lines <- readr::read_lines("nix-NETMHCIIpan-4.0-alleles-name-list")
++lines <- readr::read_lines("@mhcii40_alleles_name_list@")
  lines_rep <- stringr::str_replace_all(lines, "\t+|\\s\\s+", "\t")
  netmhcII_input_template <- suppressWarnings(
      suppressMessages(read.delim(textConnection(lines_rep), sep = "\t")))
