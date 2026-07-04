From: "Franco Biasin" <franconbiasin+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwrite-mcp: fix mkdir to nix store #538295
Date: Sat, 04 Jul 2026 03:22:19 +0000
Message-ID: <538297.patch.f14a87fc4236@nixpkgs.nixlore.dev>
In-Reply-To: <538297@nixpkgs.nixlore.dev>
References: <538297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538297/commits/f14a87fc423668ab2ac319dfd7d28823a166c7be
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playwright-mcp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/playwright-mcp/package.nix b/pkgs/by-name/pl/playwright-mcp/package.nix
index 09c30c7890af..373e75657f1c 100644
--- a/pkgs/by-name/pl/playwright-mcp/package.nix
+++ b/pkgs/by-name/pl/playwright-mcp/package.nix
@@ -30,8 +30,11 @@ buildNpmPackage rec {
     ln -s ${playwright-test}/lib/node_modules/playwright "$pkg_dir/node_modules/playwright"
     ln -s ${playwright-test}/lib/node_modules/playwright-core "$pkg_dir/node_modules/playwright-core"
 
+    # playwright-mcp creates browser profile dirs (mcp-<browser>-<hash>) inside
+    # PLAYWRIGHT_BROWSERS_PATH at runtime, so redirect them to a writable cache dir.
     wrapProgram $out/bin/playwright-mcp \
       --set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers} \
+      --run 'export PWMCP_PROFILES_DIR_FOR_TEST="''${PWMCP_PROFILES_DIR_FOR_TEST:-''${XDG_CACHE_HOME:-$HOME/.cache}/playwright-mcp-profiles}"' \
       --set-default PLAYWRIGHT_MCP_BROWSER chromium
   '';
 
