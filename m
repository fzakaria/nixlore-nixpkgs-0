From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: patch quic-go
Date: Tue, 31 Mar 2026 19:30:54 +0000
Message-ID: <505431.patch.725ed264c938@nixpkgs.nixlore.dev>
In-Reply-To: <505431@nixpkgs.nixlore.dev>
References: <505431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505431/commits/725ed264c9388a9ebae144cd4c6303c9ed3c88e5
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream patch from quic-go/quic-go#5462 to handle QUIC change in
Go 1.26.

Fixes #502836.
---
 .../networking/syncthing/default.nix            | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index f41cd2b75748..7ba34451be9c 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -8,6 +8,7 @@
   nixosTests,
   autoSignDarwinBinariesHook,
   nix-update-script,
+  fetchpatch,
 }:
 
 let
@@ -28,7 +29,7 @@ let
         hash = "sha256-bWClKODxzcSbKiKFcgDKbRGih8KaSeVpltiFDAE8sHM=";
       };
 
-      vendorHash = "sha256-Xiod2Bd+uXcOpZ0rt8my8jkNdkdUhuoz5fcce+6JMXY=";
+      vendorHash = "sha256-QTnVVsBDqnpup2PBxTMYh0UkhZ7e2Nh/lF83JU5h6K8=";
 
       nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
         # Recent versions of macOS seem to require binaries to be signed when
@@ -57,6 +58,20 @@ let
         runHook postBuild
       '';
 
+      # https://github.com/quic-go/quic-go/pull/5462
+      modPostBuild =
+        let
+          patch = fetchpatch {
+            url = "https://github.com/quic-go/quic-go/commit/8bfbd717c8379913493f3d6a80a09eb901420030.patch";
+            hash = "sha256-ULNJ7j9/VKHpZK7m2O6jTeXk+xvpED03TE0xPdlAQZ0=";
+            stripLen = 1;
+            extraPrefix = "vendor/github.com/quic-go/quic-go/";
+          };
+        in
+        ''
+          patch -p1 <${patch}
+        '';
+
       installPhase = ''
         runHook preInstall
         install -Dm755 ${target} $out/bin/${target}
