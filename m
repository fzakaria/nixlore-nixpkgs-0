From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri-system-settings: Inherit unwrapped's pkg-config test
Date: Mon, 22 Jun 2026 00:45:27 +0000
Message-ID: <534088.patch.3ad1a438e01d@nixpkgs.nixlore.dev>
In-Reply-To: <534088@nixpkgs.nixlore.dev>
References: <534088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534088/commits/3ad1a438e01dc7ba34d3ccfd4a7b5fd71dd9f91c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So automation will run it + the VM tests when referencing the wrapped derivation.
---
 .../lomiri/applications/lomiri-system-settings/wrapper.nix   | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
index 2a2112f5de3b..1d7358d967ea 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
@@ -62,7 +62,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     )
   '';
 
-  passthru.tests.standalone = nixosTests.lomiri-system-settings;
+  passthru.tests = {
+    inherit (lomiri-system-settings-unwrapped.passthru.tests) pkg-config;
+    standalone = nixosTests.lomiri-system-settings;
+  };
 
   meta = lomiri-system-settings-unwrapped.meta // {
     description = "System Settings application for Lomiri (wrapped)";
