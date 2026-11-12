From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: 18 -> 21
Date: Thu, 12 Nov 2026 22:42:57 +0000
Message-ID: <587408.patch.088dc5e16fbf@nixpkgs.nixlore.dev>
In-Reply-To: <587408@nixpkgs.nixlore.dev>
References: <587408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587408/commits/088dc5e16fbf4c440ba085c05ccd568cab315f7d
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   |  9 +++++++--
 pkgs/by-name/gr/grayjay/package.nix | 15 ++++++++-------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index c761e2390413..3c835bc2e51a 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -11,8 +11,8 @@
   },
   {
     "pname": "FCastSenderSDKDotnet",
-    "version": "0.0.7",
-    "hash": "sha256-/eHsYJd+7cqDVMW+XiKBPBrjR+eVLUpYazb96Bh3fac="
+    "version": "0.1.0",
+    "hash": "sha256-bVH39y8ZORginy/Zvf7mXNoOvSkx5VqdhYlxl8x091E="
   },
   {
     "pname": "Fizzler",
@@ -234,6 +234,11 @@
     "version": "4.3.0",
     "hash": "sha256-SrHqT9wrCBsxILWtaJgGKd6Odmxm8/Mh7Kh0CUkZVzA="
   },
+  {
+    "pname": "runtime.linux-arm64.Microsoft.DotNet.ILCompiler",
+    "version": "8.0.33",
+    "hash": "sha256-Nqn16qXGa1LABaBTvTJKRQpedPPlFt4QFdakMVSQE90="
+  },
   {
     "pname": "runtime.native.System",
     "version": "4.3.0",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index a08815021f19..7a1ad6fc179c 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -48,19 +48,20 @@
   unzip,
 }:
 let
-  version = "18";
+  version = "21";
+  justcefVersion = "22";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-dhXUjj9x8v1bfHLPxNtcysj/eKeT3kkSeVuX6PKoykE=";
+    hash = "sha256-R1OzQdoA2w9sl/PDXeahy8HsuzO60fIU4Pq3pqIGmXU=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
   justcefNative = fetchurl {
-    url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
-    hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
+    url = "https://static.grayjay.app/justcef/${justcefVersion}/JustCefNative-linux-x64.zip";
+    hash = "sha256-Ehv4JoF/KOn5TM9p8ZrWdre+wblDIoEp0/PXFl56q5s=";
   };
   getLibrary =
     pkg: libnm:
@@ -115,7 +116,7 @@ buildDotnetModule (finalAttrs: {
     "Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj"
     "Grayjay.Desktop.CEF/Grayjay.Desktop.CEF.csproj"
     "FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj"
-    "JustCef/JustCef.csproj"
+    "JustCef/cs/JustCef.csproj"
   ];
 
   testProjectFile = [
@@ -146,9 +147,9 @@ buildDotnetModule (finalAttrs: {
     rm -r Grayjay.ClientServer/wwwroot/web
     cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
 
-    mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
+    mkdir -p JustCef/cs/obj/justcef/net8.0/${justcefVersion}/linux-x64
     cp ${justcefNative} \
-      JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
+      JustCef/cs/obj/justcef/net8.0/${justcefVersion}/linux-x64/JustCefNative-linux-x64.zip
   '';
 
   postInstall = ''
