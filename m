From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/82] ulfius: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:48 +0000
Message-ID: <557451.patch.bae8a721d98b@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/bae8a721d98b1b4ede0f6c04cec505dcf6a691ac
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344467071
---
 pkgs/by-name/ul/ulfius/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
index 21542df0d6ad..6db5cbc75f7d 100644
--- a/pkgs/by-name/ul/ulfius/package.nix
+++ b/pkgs/by-name/ul/ulfius/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  # Fix build w/ glibc-2.44
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   propagatedBuildInputs = [
     libmicrohttpd
     orcania
