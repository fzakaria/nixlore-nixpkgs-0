From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixComponents: gate GCC flags on Nix 2.32+
Date: Tue, 07 Oct 2025 21:52:17 +0000
Message-ID: <449668.patch.8f277e153794@nixpkgs.nixlore.dev>
In-Reply-To: <449668@nixpkgs.nixlore.dev>
References: <449668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449668/commits/8f277e153794cdab0b676e09a6ed67d88e583cc4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on advice from @xokdvium on Matrix.
---
 .../package-management/nix/modular/packaging/components.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/modular/packaging/components.nix b/pkgs/tools/package-management/nix/modular/packaging/components.nix
index f140fb4a9f49..2a8b5e12a4c4 100644
--- a/pkgs/tools/package-management/nix/modular/packaging/components.nix
+++ b/pkgs/tools/package-management/nix/modular/packaging/components.nix
@@ -154,7 +154,10 @@ let
   };
 
   mesonLibraryLayer = finalAttrs: prevAttrs: {
-    preConfigure =
+    # See https://github.com/NixOS/nix/pull/14105 -- enabling this only for Nix 2.32+ as there are
+    # reports of undefined behavior on previous versions. Note that this does //not// use
+    # `finalAttrs.version` in order to avoid infinite recursion.
+    ${if lib.versionOlder version "2.32" then null else "preConfigure"} =
       let
         interpositionFlags = [
           "-fno-semantic-interposition"
