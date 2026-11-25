From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latte-integrale: fix build with stdc++17
Date: Wed, 25 Nov 2026 01:06:50 +0000
Message-ID: <592764.patch.d52e660c85d2@nixpkgs.nixlore.dev>
In-Reply-To: <592764@nixpkgs.nixlore.dev>
References: <592764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592764/commits/d52e660c85d29058baa141726433950af7581891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1cfa3904fd0003baef1f6accf6fbedda460da371)
---
 pkgs/by-name/la/latte-integrale/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/latte-integrale/package.nix b/pkgs/by-name/la/latte-integrale/package.nix
index 57060b7864e9..5798e43acc9b 100644
--- a/pkgs/by-name/la/latte-integrale/package.nix
+++ b/pkgs/by-name/la/latte-integrale/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # fails with configure: error: C compiler cannot create executables
+  makeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "CXXFLAGS=-std=gnu++17" ];
+
   buildInputs = [
     gmp
     ntl
