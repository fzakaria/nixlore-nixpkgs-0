From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv: build OpenBSD static binaries as PIE
Date: Fri, 14 Aug 2026 03:42:46 +0000
Message-ID: <552510.patch.0da3b750304d@nixpkgs.nixlore.dev>
In-Reply-To: <552510@nixpkgs.nixlore.dev>
References: <552510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552510/commits/0da3b750304d96c952a4a85ceb08e6fa6f9469dc
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBSD's rcrt0 expects the linker-provided _DYNAMIC symbol.

Assisted-by: Codex (GPT-5.6-Sol)
---
 pkgs/stdenv/adapters.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index fb15a93de819..c8e12c7ede12 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -95,6 +95,8 @@ rec {
             (mkDerivationSuper args).overrideAttrs (
               args:
               (
+                # OpenBSD's rcrt0 expects the linker-provided _DYNAMIC symbol
+                # emitted for static PIE executables.
                 if (args ? NIX_CFLAGS_LINK) then
                   lib.warn
                     (
@@ -103,12 +105,18 @@ rec {
                       + lib.optionalString (args ? version) "-${args.version}"
                     )
                     {
-                      NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
+                      NIX_CFLAGS_LINK =
+                        toString (args.NIX_CFLAGS_LINK or "")
+                        + " -static"
+                        + lib.optionalString stdenv.hostPlatform.isOpenBSD " -pie";
                     }
                 else
                   {
                     env = (args.env or { }) // {
-                      NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -static";
+                      NIX_CFLAGS_LINK =
+                        toString (args.env.NIX_CFLAGS_LINK or "")
+                        + " -static"
+                        + lib.optionalString stdenv.hostPlatform.isOpenBSD " -pie";
                     };
                   }
               )
