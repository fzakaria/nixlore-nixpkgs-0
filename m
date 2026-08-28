From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/82] dtc: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:10:46 +0000
Message-ID: <557451.patch.00b73f98545d@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/00b73f98545dd811cffb259767de46b09478339c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/dt/dtc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index 17fe8f5653e3..a65192ee8daa 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -74,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Required for installation of Python library and is innocuous otherwise.
   env.DESTDIR = "/";
+  # glibc 2.43 C23 const-preserving strchr/strstr macros
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
 
   mesonAutoFeatures = "auto";
   mesonFlags = [
