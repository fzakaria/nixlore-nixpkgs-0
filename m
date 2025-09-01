From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add a patch from upstream
Date: Mon, 01 Sep 2025 10:56:36 +0000
Message-ID: <439142.patch.14381119fc29@nixpkgs.nixlore.dev>
In-Reply-To: <439142@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142/commits/14381119fc29dae14881fd2b1092ed6ef4248604
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 7d2ae95350ad..ab1549ad53a0 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -10,6 +10,7 @@
   stdenv,
   llvmPackages_19,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   python3,
@@ -88,6 +89,13 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   dontCargoSetupPostUnpack = true;
+  patches = [
+    # Should not be necessary after 25.9
+    (fetchpatch {
+      url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
+      sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
+    })
+  ];
 
   postPatch = ''
     patchShebangs src/ utils/
