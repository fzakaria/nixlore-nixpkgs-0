From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Thu, 09 Apr 2026 12:00:26 +0000
Message-ID: <491453.c4214038173@nixpkgs.nixlore.dev>
In-Reply-To: <491453@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#issuecomment-4214038173
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most recent force-push contains these changes.

```diff
diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
index 511724f4a915..4f4985d3b5b8 100644
--- a/pkgs/by-name/az/azure-mcp/package.nix
+++ b/pkgs/by-name/az/azure-mcp/package.nix
@@ -27,8 +27,9 @@ let
       hash = "sha256-gEpIxioXcx4AXSuinWFM1D5BkVGOzIoGC/1plNyBFgU=";
     };
   };
+  unavailable = throw "azure-mcp package is not available for this platform.";
   src = fetchzip {
-    inherit (srcs.${stdenv.hostPlatform.system}) url hash;
+    inherit (srcs.${stdenv.hostPlatform.system} or unavailable) url hash;
     stripRoot = false;
   };
 in
@@ -79,16 +80,12 @@ stdenv.mkDerivation {
       resources including storage, compute, databases, and more.
     '';
     homepage = "https://github.com/microsoft/mcp";
-    changelog = "https://github.com/microsoft/mcp/blob/main/servers/Azure.Mcp.Server/CHANGELOG.md";
+    changelog = "https://github.com/microsoft/mcp/blob/Template.Mcp.Server-${version}/servers/Azure.Mcp.Server/CHANGELOG.md";
     license = lib.licenses.mit;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
+    platforms = lib.attrNames srcs;
     mainProgram = "azure-mcp";
     maintainers = with lib.maintainers; [ sheeeng ];
   };
 }
```
