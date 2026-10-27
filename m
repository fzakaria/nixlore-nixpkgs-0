From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] jazz2: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:39 +0000
Message-ID: <579597.patch.3adb6ff92071@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/3adb6ff92071c17f36eea77c6b328cbafd78c0a7
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ja/jazz2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ja/jazz2/package.nix b/pkgs/by-name/ja/jazz2/package.nix
index a25411567d34..50c605c42b0c 100644
--- a/pkgs/by-name/ja/jazz2/package.nix
+++ b/pkgs/by-name/ja/jazz2/package.nix
@@ -46,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "NCINE_OVERRIDE_CONTENT_PATH" "${jazz2-content}")
   ];
 
+  # CMake installs the metainfo only for Flatpak builds (`NCINE_BUILD_FLATPAK`)
+  postInstall = ''
+    install -Dm644 ../Sources/project.metainfo.xml $out/share/metainfo/dev.de4th.jazz2.metainfo.xml
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
