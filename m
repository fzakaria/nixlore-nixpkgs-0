From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] azure-static-sites-client: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:22 +0000
Message-ID: <541168.patch.ea839121879a@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/ea839121879a3124e84c318a625dba6491535ad4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn’t actually support the platform, anyway…
---
 .../az/azure-static-sites-client/package.nix     | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/az/azure-static-sites-client/package.nix b/pkgs/by-name/az/azure-static-sites-client/package.nix
index c007204348f1..51bb767bfabf 100644
--- a/pkgs/by-name/az/azure-static-sites-client/package.nix
+++ b/pkgs/by-name/az/azure-static-sites-client/package.nix
@@ -16,23 +16,15 @@
 let
   versions = lib.importJSON ./versions.json;
   flavor = lib.head (lib.filter (x: x.version == versionFlavor) versions);
-  fetchBinary =
-    runtimeId:
-    fetchurl {
-      url = flavor.files.${runtimeId}.url;
-      sha256 = flavor.files.${runtimeId}.sha;
-    };
-  sources = {
-    "x86_64-linux" = fetchBinary "linux-x64";
-  };
 in
 stdenv.mkDerivation {
   pname = "StaticSitesClient-${versionFlavor}";
   version = flavor.buildId;
 
-  src =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  src = fetchurl {
+    url = flavor.files.linux-x64.url;
+    sha256 = flavor.files.linux-x64.sha;
+  };
 
   nativeBuildInputs = [
     autoPatchelfHook
