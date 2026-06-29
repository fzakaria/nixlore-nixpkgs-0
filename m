From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lepton: fix build with cmake 4
Date: Mon, 29 Jun 2026 17:00:10 +0000
Message-ID: <536728.patch.b5d5c09dc6d6@nixpkgs.nixlore.dev>
In-Reply-To: <536728@nixpkgs.nixlore.dev>
References: <536728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536728/commits/b5d5c09dc6d618fc4b956b2973189c1126d29c7d
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake 4 rejects cmake_minimum_required < 3.5; upstream still uses 2.8.

Assisted-by: Grok 4.3 (xAI)
---
 pkgs/by-name/le/lepton/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/le/lepton/package.nix b/pkgs/by-name/le/lepton/package.nix
index 336afe9a1b16..50d823e0eae7 100644
--- a/pkgs/by-name/le/lepton/package.nix
+++ b/pkgs/by-name/le/lepton/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation {
   ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ glibc.static ];
 
+  # CMake 4 rejects cmake_minimum_required < 3.5 (upstream uses 2.8).
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];
+
   meta = {
     homepage = "https://github.com/dropbox/lepton";
     description = "Tool to losslessly compress JPEGs";
