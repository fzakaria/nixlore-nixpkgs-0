From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf: remove vendored ca bundle
Date: Wed, 21 Oct 2026 20:00:21 +0000
Message-ID: <576979.patch.c33aa3a53ece@nixpkgs.nixlore.dev>
In-Reply-To: <576979@nixpkgs.nixlore.dev>
References: <576979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576979/commits/c33aa3a53eceea4ebdd1826c159684288e18b130
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unused in our configuration and produces a false positive when
scanning for vendored ca bundles.

See https://github.com/NixOS/nixpkgs/issues/576541
---
 pkgs/by-name/ne/netsurf-browser/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ne/netsurf-browser/package.nix b/pkgs/by-name/ne/netsurf-browser/package.nix
index 0ee843fbd1a0..aad3218c546e 100644
--- a/pkgs/by-name/ne/netsurf-browser/package.nix
+++ b/pkgs/by-name/ne/netsurf-browser/package.nix
@@ -146,6 +146,15 @@ stdenv.mkDerivation (finalAttrs: {
     "TARGET=${uilib}"
   ];
 
+  postInstall = ''
+    # Unused in our configuration.
+    # See https://github.com/netsurf-browser/netsurf/blob/9d93ad260796dc43cba840d3e28740f2cda56efc/content/fetchers/curl.c#L2071
+    # and grep src for ca_bundle and ca_path to see the platforms that do use it.
+    # We remove it to avoid a false positive when looking for vendored ca-bundles.
+    # https://github.com/NixOS/nixpkgs/issues/576541
+    rm $out/share/ca-bundle.txt
+  '';
+
   meta = {
     homepage = "https://www.netsurf-browser.org/";
     description = "Free, open source, small web browser";
