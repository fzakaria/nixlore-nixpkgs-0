From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/43] beamerpresenter: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:27 +0000
Message-ID: <579597.patch.805a6d9671e7@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/805a6d9671e771411357e6e58296765954134e2c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/be/beamerpresenter/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/be/beamerpresenter/package.nix b/pkgs/by-name/be/beamerpresenter/package.nix
index 365984034f72..57c12617ce7f 100644
--- a/pkgs/by-name/be/beamerpresenter/package.nix
+++ b/pkgs/by-name/be/beamerpresenter/package.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DQT_VERSION_MAJOR=${lib.versions.major qt6.qtbase.version}"
   ];
 
+  postInstall = ''
+    install -Dm644 ../packaging/io.github.stiglers_eponym.BeamerPresenter.metainfo.xml -t $out/share/metainfo
+  '';
+
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
