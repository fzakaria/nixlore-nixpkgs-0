From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] quartus-prime-lite.unwrapped: make it easier to override URL
Date: Mon, 27 Jul 2026 14:35:16 +0000
Message-ID: <546323.patch.7c34afcb722a@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323/commits/7c34afcb722a91c91aa79efd020a68c03915f6bc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the following overlay:

```nix
final: prev:

{
  quartus = prev.quartus-prime-lite.override {
    withQuesta = false;
    unwrapped =
      (prev.quartus-prime-lite.unwrapped.override {
        withQuesta = false;
        supportedDevices = [ "Cyclone IV" ];
      }).overrideAttrs
        (
          finalAttrs: prevAttrs: {
            version = "21.1.1.850";
            passthru = prevAttrs.passthru // {
              deviceIds = {
                "Cyclone IV" = "cyclone";
              };
              components = {
                "cyclone" = "sha256-9RTduu3n9JuMsHRfNJdYi3RWQx0jNCo77K3yNeaDuvY=";
              };
              installers = {
                "QuartusLiteSetup-${finalAttrs.version}-linux.run" = "sha256-6lUHQKL8LU70WeRTT1nMsGqaqjmvo9hWlbFQPBMl/0o=";
              };
              URLdir = "21.1std.1/850/ib_installers";
            };
          }
        );
  };
}
```
---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 00404e90ef80..c87343591a8c 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -133,12 +133,15 @@ stdenv.mkDerivation (finalAttrs: {
         "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
     };
     mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
+    # Make it a bit easier to override the download URL schema.
+    baseURL = "https://downloads.intel.com/akdlm/software/acdsinst";
+    # e.g. "23.1std.1.993" -> "23.1std/993"
+    URLdir = "${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers";
     download =
       name: hash:
       fetchurl {
         inherit name hash;
-        # e.g. "23.1std.1.993" -> "23.1std/993"
-        url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers/${name}";
+        url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
       };
   };
 
