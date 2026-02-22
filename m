From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc
Date: Sun, 22 Feb 2026 17:11:26 +0000
Message-ID: <493084.patch.62b9f45fad1e@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084/commits/62b9f45fad1e1dfde8b9e2a8921b0783a355e965
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now properly supported by rustc, ABI component of the triplet just differs from the one recognised by GCC and
Clang.
---
 lib/systems/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 2bd3f8927277..1f6bb4e7646a 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -539,10 +539,14 @@ let
                 .${cpu.name} or cpu.name;
               vendor_ = final.rust.platform.vendor;
               abi_ =
-                # We're very explicit about the POWER ELF ABI w/ glibc in our parsing, while Rust is not.
-                # TODO: Somehow ensure that Rust actually *uses* the correct ABI, and not just a libc-based default.
-                if (lib.strings.hasPrefix "powerpc" cpu.name) && (lib.strings.hasPrefix "gnuabielfv" abi.name) then
-                  "gnu"
+                # Rustc uses different triplets for ELFv1 & ELFv2 w/ glibc.
+                # (we reject just "gnu" due to ambiguity, musl is ELFv2-only)
+                if (cpu.name == "powerpc64" && kernel.name == "linux") then
+                  {
+                    "gnuabielfv1" = "gnu";
+                    "gnuabielfv2" = "gnuelfv2";
+                  }
+                  .${abi.name} or abi.name
                 else
                   abi.name;
 
