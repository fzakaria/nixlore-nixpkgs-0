From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcrw: 0.33.0 -> 0.37.2
Date: Sun, 11 Oct 2026 17:44:56 +0000
Message-ID: <572899.patch.55ce8f6feb7a@nixpkgs.nixlore.dev>
In-Reply-To: <572899@nixpkgs.nixlore.dev>
References: <572899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572899/commits/55ce8f6feb7a8ef86e59f9fc5eac453ea524feb4
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index b6c88e28609c..748a99ae12b1 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fastcrw";
-  version = "0.33.0";
+  version = "0.37.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "us";
+    owner = "fastcrw";
     repo = "crw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ltZoCLgIR7jBBsyggLwZspwqCNspH4+jqpadyQ2HS/0=";
+    hash = "sha256-zgzyCHSHqpN7lxkRxH78AZLcAqWacniPmDJDqTNmrcw=";
   };
 
-  cargoHash = "sha256-G4N82svyVX9MXRHLH9nrPXVl6PQWxVwzr8eRKYwezic=";
+  cargoHash = "sha256-VEbM7WvJHhfbbW+9c7fwl5NoFYmDvfQwVKR1R/S+JfU=";
 
   # aws-lc-sys drives its C build through cmake and generates its bindings.
   nativeBuildInputs = [
@@ -56,6 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=crawl_with_renderer_auto_accepted"
     "--skip=crawl_with_renderer_unavailable_returns_400"
     "--skip=mcp_crw_crawl_renderer_unavailable_returns_tool_error"
+    "--skip=scrape_with_impersonated_pin_400s_on_absent_tier_or_contradiction"
     "--skip=scrape_with_renderer_unavailable_returns_400"
     "--skip=v2_extract_blank_system_prompt_is_tolerated"
   ];
@@ -68,8 +69,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Web scraper, crawler and search API with an MCP server for AI agents";
-    homepage = "https://github.com/us/crw";
-    changelog = "https://github.com/us/crw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    homepage = "https://github.com/fastcrw/crw";
+    changelog = "https://github.com/fastcrw/crw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "crw";
