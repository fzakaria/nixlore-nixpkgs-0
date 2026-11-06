From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] opentofu.withPlugins: clear errors for bad overrides
Date: Fri, 06 Nov 2026 09:48:47 +0000
Message-ID: <583948.patch.ff49deef1a50@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/ff49deef1a50f95a10df9fabcba0bc0b430deb3e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 1b19df982ba4..aa7a983da752 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -175,9 +175,17 @@ let
             # 3. Specifying overrides on the wrapper is unsupported.
             #
             # See nixpkgs#158620 for details.
-            overrideDerivation = f: (pluggable (opentofu.overrideDerivation f)).withPlugins plugins;
             overrideAttrs = f: (pluggable (opentofu.overrideAttrs f)).withPlugins plugins;
-            override = x: (pluggable (opentofu.override x)).withPlugins plugins;
+
+            # It could be supported by getting the opentofu attribute through
+            # callPackage instead, but that wouldn't solve the undoing of
+            # overrideAttrs anyway.
+            # Until we have https://github.com/NixOS/nixpkgs/issues/273815, we're
+            # better off requiring override to go first and save the user
+            # potential headaches.
+            override = abort "(opentofu.withPlugins ...).override is not supported. Call .override before calling any other attributes.";
+            # Similarly, except overrideDerivation is on the way out.
+            overrideDerivation = abort "(opentofu.withPlugins ...).overrideDerivation is not supported. Use overrideAttrs instead.";
 
             /**
               The opentofu package before pinning the plugins with `withPlugins`
