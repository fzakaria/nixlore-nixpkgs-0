From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] ibus-engines.table-others: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:31 +0000
Message-ID: <576368.patch.2232c0a81eb3@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/2232c0a81eb3949b10208301d890590266f9284d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 .../inputmethods/ibus-engines/ibus-table-others/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix
index b74249cabd42..7bc82c9074a7 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-others/default.nix
@@ -8,12 +8,12 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ibus-table-others";
   version = "1.3.22";
 
   src = fetchurl {
-    url = "https://github.com/moebiuscurve/ibus-table-others/releases/download/${version}/${pname}-${version}.tar.gz";
+    url = "https://github.com/moebiuscurve/ibus-table-others/releases/download/${finalAttrs.version}/ibus-table-others-${finalAttrs.version}.tar.gz";
     hash = "sha256-DnBNOj0fqCkoJThJvEej0qxHAsVgLHm6r4qcOLCrMqM=";
   };
 
@@ -41,4 +41,4 @@ stdenv.mkDerivation rec {
       McSinyx
     ];
   };
-}
+})
