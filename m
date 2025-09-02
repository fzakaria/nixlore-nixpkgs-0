From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moneydance: Put gsettings on PATH
Date: Tue, 02 Sep 2025 15:07:39 +0000
Message-ID: <439592.patch.e5f4a543b527@nixpkgs.nixlore.dev>
In-Reply-To: <439592@nixpkgs.nixlore.dev>
References: <439592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439592/commits/e5f4a543b5275895725496373c192a8560224e85
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experimentally, some Java GUI toolkit implementations (at least the GTK
one and the experimental Wayland/Vulkan one) exec gsettings on the PATH.
---
 pkgs/by-name/mo/moneydance/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index a0ae7b0c2cd7..7c86b1cacbfa 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   fetchzip,
   makeWrapper,
+  glib,
   openjdk23,
   clientJdk ? openjdk23.override { enableJavaFX = true; },
   wrapGAppsHook3,
@@ -68,7 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
       # This is in postFixup because gappsWrapperArgs is generated in preFixup
       makeWrapper ${clientJdk}/bin/java $out/bin/moneydance \
         "''${gappsWrapperArgs[@]}" \
-        --add-flags ${lib.escapeShellArg (lib.escapeShellArgs finalJvmFlags)}
+        --add-flags ${lib.escapeShellArg (lib.escapeShellArgs finalJvmFlags)} \
+        --suffix PATH : ${lib.makeBinPath [ glib ]}
     '';
 
   passthru = {
