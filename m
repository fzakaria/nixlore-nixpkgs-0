From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] gnuradio: add versionCheckHook
Date: Wed, 07 Oct 2026 13:45:19 +0000
Message-ID: <571327.patch.310cea580703@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/310cea580703ce5307b0a00a8c3066738749b93f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 8cdd4a85ddfe..9224b2d87466 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -11,6 +11,7 @@
   cppunit,
   ctestCheckHook,
   writableTmpDirAsHomeHook,
+  versionCheckHook,
   orc,
   boost,
   spdlog,
@@ -386,6 +387,9 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     # Deps that are potentially overridden and are used inside GR plugins - the same version must
     inherit
