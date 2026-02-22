From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Revert "lib.systems: Simplify ABI on POWER for rust.rustcTarget"
Date: Sun, 22 Feb 2026 18:28:04 +0000
Message-ID: <493090.patch.9ee8c7cec2b4@nixpkgs.nixlore.dev>
In-Reply-To: <493090@nixpkgs.nixlore.dev>
References: <493090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493090/commits/9ee8c7cec2b4e01cea842af0fcfafce9082ea69d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8b06bf875c0e494d59430cdf108656debc45f224.
---
 lib/systems/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 534af380738d..f24156eecfbc 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -490,13 +490,6 @@ let
                 }
                 .${cpu.name} or cpu.name;
               vendor_ = final.rust.platform.vendor;
-              abi_ =
-                # We're very explicit about the POWER ELF ABI w/ glibc in our parsing, while Rust is not.
-                # TODO: Somehow ensure that Rust actually *uses* the correct ABI, and not just a libc-based default.
-                if (lib.strings.hasPrefix "powerpc" cpu.name) && (lib.strings.hasPrefix "gnuabielfv" abi.name) then
-                  "gnu"
-                else
-                  abi.name;
             in
             # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
             args.rust.rustcTarget or args.rustc.config or (
@@ -507,7 +500,7 @@ let
               if final.isWasi then
                 "${cpu_}-wasip1"
               else
-                "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi_}"}"
+                "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi.name}"}"
             );
 
           # The name of the rust target if it is standard, or the json file
