From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] fluux-messenger: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:23 +0000
Message-ID: <574150.patch.a8c2df178d2c@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/a8c2df178d2c7ff1a93dd8bc369aefa28aae708b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/fl/fluux-messenger/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index a6eff1c14cf6..278a5786f8ea 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -85,7 +85,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preCheck = "export buildAndTestSubdir=${finalAttrs.cargoRoot}";
   # tauriInstallHook only works when we are in cargoRoot
   preInstall = "pushd $buildAndTestSubdir";
-  postInstall = "popd";
+  postInstall = ''
+    popd
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 packaging/flatpak/net.processone.fluux.metainfo.xml -t $out/share/metainfo
+  '';
 
   # Stripping the Share Extension executable invalidates its bundle signature.
   stripExclude = lib.optionals stdenv.hostPlatform.isDarwin [ "FluuxShare" ];
