From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t3code: document downloaded browser requirements
Date: Sun, 18 Oct 2026 17:29:17 +0000
Message-ID: <575675.patch.d9efe4373fce@nixpkgs.nixlore.dev>
In-Reply-To: <575675@nixpkgs.nixlore.dev>
References: <575675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575675/commits/d9efe4373fcea1579e0d6aafc7db0bb18af6dcbd
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain which desktop features use the downloaded headless browser and
that NixOS currently requires nix-ld or manual ELF patching to run it.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 333fc4401b0f..9176768a5e2a 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -82,8 +82,9 @@ let
       "T3CODE_RESOURCE_MONITOR_PATH"
       (lib.getExe t3code-resource-monitor)
     ]
-    # Both entry points can start the headless browser downloaded at runtime,
-    # whose libraries cannot be patched into its RPATH during the build.
+    # HTML previews and recording use the downloaded headless browser even in
+    # desktop mode. Its RPATH cannot be patched during the build.
+    # On NixOS, running it currently requires nix-ld or manual ELF patching.
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "--prefix"
       "LD_LIBRARY_PATH"
