From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] opentofu.withPlugins: expose .unwrapped package
Date: Fri, 06 Nov 2026 09:48:45 +0000
Message-ID: <583948.patch.a4b798b4f5ac@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948/commits/a4b798b4f5ac437630594684d40de1bbd2efb214
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 10c76b4f6c2f..7edce0c9678f 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -166,6 +166,11 @@ let
             overrideDerivation = f: (pluggable (opentofu.overrideDerivation f)).withPlugins plugins;
             overrideAttrs = f: (pluggable (opentofu.overrideAttrs f)).withPlugins plugins;
             override = x: (pluggable (opentofu.override x)).withPlugins plugins;
+
+            /**
+              The opentofu package before pinning the plugins with `withPlugins`
+            */
+            unwrapped = opentofu;
           };
         in
         # Don't bother wrapping unless we actually have plugins, since the wrapper will stop automatic downloading
