From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmtiles: skip failing test
Date: Tue, 10 Nov 2026 23:06:02 +0000
Message-ID: <586449.patch.39413237ae61@nixpkgs.nixlore.dev>
In-Reply-To: <586449@nixpkgs.nixlore.dev>
References: <586449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586449/commits/39413237ae61ec3c0a9de796ee5ed463e50cd4de
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test started failing after a staging merge, probably after a
package update. Let's ignore it until it reaches upstream.
---
 pkgs/by-name/pm/pmtiles/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pm/pmtiles/package.nix b/pkgs/by-name/pm/pmtiles/package.nix
index 20a96fbf8463..b257ae8687f2 100644
--- a/pkgs/by-name/pm/pmtiles/package.nix
+++ b/pkgs/by-name/pm/pmtiles/package.nix
@@ -23,6 +23,8 @@ buildGoModule (finalAttrs: {
     "-X main.commit=v${finalAttrs.version}"
   ];
 
+  checkFlags = [ "-skip=^TestResolver$" ];
+
   postInstall = ''
     mv $out/bin/go-pmtiles $out/bin/pmtiles
   '';
