From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-minimal-bootstrap-sources: fix build
Date: Wed, 04 Feb 2026 14:53:24 +0000
Message-ID: <486942.patch.f58e4db7270d@nixpkgs.nixlore.dev>
In-Reply-To: <486942@nixpkgs.nixlore.dev>
References: <486942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486942/commits/f58e4db7270d931a448e34fcbcee089d2cf669de
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
index 89c6ca17e3f3..6faf4a175f51 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
@@ -27,6 +27,7 @@ fetchFromGitHub {
   owner = "oriansj";
   repo = "stage0-posix";
   sha256 = expected.outputHash;
+  deepClone = true;
   fetchSubmodules = true;
   postFetch = ''
     # Seed binaries will be fetched separately
@@ -40,6 +41,9 @@ fetchFromGitHub {
       $out/M2-Planet/M2libc \
       $out/mescc-tools/M2libc \
       $out/mescc-tools-extra/M2libc
+
+    # deepClone causes .git to be present, remove
+    rm -rf $out/*/.git $out/.git
   '';
 
   meta = {
