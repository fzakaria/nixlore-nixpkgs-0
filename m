From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] windows.sdk: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:27 +0000
Message-ID: <568021.patch.f45a1f4088fc@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/f45a1f4088fc1ebb66cde556a88153d582f2df91
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/msvcSdk/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
index 05a728dee6e7..366e5c2947f0 100644
--- a/pkgs/os-specific/windows/msvcSdk/default.nix
+++ b/pkgs/os-specific/windows/msvcSdk/default.nix
@@ -93,11 +93,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "MSVC SDK and Windows CRT for cross compiling";
     homepage = "https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/";
     maintainers = [ lib.maintainers.RossSmyth ];
-    license = {
-      deprecated = false;
+    license = lib.licenses.mkLicense {
       fullName = "Microsoft Software License Terms";
       shortName = "msvc";
-      spdxId = "unknown";
       free = false;
       url = "https://www.visualstudio.com/license-terms/mt644918/";
     };
