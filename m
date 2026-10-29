From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: fix macOS builds
Date: Thu, 29 Oct 2026 12:18:23 +0000
Message-ID: <580491.patch.2b98b417f774@nixpkgs.nixlore.dev>
In-Reply-To: <580491@nixpkgs.nixlore.dev>
References: <580491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580491/commits/2b98b417f774ea0828243c4fb3de0ce737821c2e
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS, the /tmp dir is symlinked to /private/tmp inside the sandbox.
Some tests were resolving the symlink of /tmp and comparing the value to
what it was before the symlink got applied.

Since we were the ones exporting TMPDIR to /tmp, the fix is to simply
export it to $(realpath /tmp). I've confirmed that this builds fine on
macOS now.
---
 pkgs/by-name/qu/qui/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 4d57d274430a..01a55fbcd74f 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -73,9 +73,11 @@ buildGo127Module (finalAttrs: {
   # some season-pack tests use non-existent source paths (e.g. /media/...) and
   # assert on a same-filesystem check that resolves them up to /. go's
   # t.TempDir honours $TMPDIR, which defaults to /build. so just point it to
-  # something sane
+  # something sane. We use realpath, because on macOS it's symliked to
+  # /private/tmp during the build, and tests were failing when comparing
+  # non-resolved paths to resolved paths.
   preCheck = ''
-    export TMPDIR=/tmp
+    export TMPDIR="$(realpath /tmp)"
   '';
 
   checkFlags = [
