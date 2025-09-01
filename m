From: "Konstantin Bogdanov" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/cl/clickhouse/generic.nix
Date: Mon, 01 Sep 2025 10:56:38 +0000
Message-ID: <439142.patch.f0f005c8123d@nixpkgs.nixlore.dev>
In-Reply-To: <439142@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142/commits/f0f005c8123dd6385ca5bc3a60c1dac112709430
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: misuzu <neironyan@gmail.com>
---
 pkgs/by-name/cl/clickhouse/generic.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index ed4d9a05abb7..2fd4c47dd1cd 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -89,13 +89,12 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   dontCargoSetupPostUnpack = true;
-  patches = [
-    # Should not be necessary after 25.9
-    (lib.optionalString (lib.versions.majorMinor version == "25.8") (fetchpatch {
-      url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
-      sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
-    }))
-  ];
+
+  # Should not be necessary after 25.9
+  patches = lib.optional (lib.versions.majorMinor version == "25.8") (fetchpatch {
+    url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
+    sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
+  });
 
   postPatch = ''
     patchShebangs src/ utils/
