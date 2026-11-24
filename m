From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] qui: fix macOS builds
Date: Tue, 24 Nov 2026 09:27:48 +0000
Message-ID: <592503.patch.9691bfd73dae@nixpkgs.nixlore.dev>
In-Reply-To: <592503@nixpkgs.nixlore.dev>
References: <592503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592503/commits/9691bfd73dae6b176b5f00b816ccb1b4f380c4de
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

(cherry picked from commit 2b98b417f774ea0828243c4fb3de0ce737821c2e)
---
 pkgs/by-name/qu/qui/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index fa763212f82c..59ae94051ac5 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -75,9 +75,11 @@ buildGo127Module (finalAttrs: {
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
