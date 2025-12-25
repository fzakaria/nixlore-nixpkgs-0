From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] format: fix indentation in bpftune
Date: Thu, 25 Dec 2025 01:45:55 +0000
Message-ID: <473980.patch.166659fc206f@nixpkgs.nixlore.dev>
In-Reply-To: <473980@nixpkgs.nixlore.dev>
References: <473980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473980/commits/166659fc206f27c65989e71e47941bb86e54e90a
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftune/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
index 8bbaa4cf6b12..a240e9115333 100644
--- a/pkgs/by-name/bp/bpftune/package.nix
+++ b/pkgs/by-name/bp/bpftune/package.nix
@@ -23,9 +23,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-clfR2nZKB9ztfUEw+znr9/Rdefv4K+mTeRCSBLIBmVY=";
   };
 
-# Only run this patch if /lib/modules exists
-# because older versions hardcoded that path
-# but in 0.4-2 the code no longer uses it
+  # Only run this patch if /lib/modules exists
+  # because older versions hardcoded that path
+  # but in 0.4-2 the code no longer uses it
   postPatch = ''
     substituteInPlace src/Makefile \
       --replace-fail /sbin /bin \
@@ -39,8 +39,6 @@ stdenv.mkDerivation rec {
     fi
   '';
 
-
-
   nativeBuildInputs = [
     clang
     bpftools
