From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpkg: Rely on tool to fail itself, do not do extension-based detection
Date: Thu, 15 Oct 2026 14:49:58 +0000
Message-ID: <574487.patch.4f38c1973d49@nixpkgs.nixlore.dev>
In-Reply-To: <574487@nixpkgs.nixlore.dev>
References: <574487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574487/commits/4f38c1973d4966e4106797bab158f9f65eb8a8ae
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpkg/setup-hook.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dpkg/setup-hook.sh b/pkgs/by-name/dp/dpkg/setup-hook.sh
index 326f06eff318..9fe318c6082c 100644
--- a/pkgs/by-name/dp/dpkg/setup-hook.sh
+++ b/pkgs/by-name/dp/dpkg/setup-hook.sh
@@ -1,6 +1,5 @@
 unpackCmdHooks+=(_tryDpkgDeb)
 _tryDpkgDeb() {
-    if ! [[ "$curSrc" =~ \.deb$ ]]; then return 1; fi
     # Don't use dpkg-deb -x as that will error if the archive contains a file
     # or directory with a setuid bit in its permissions. This is because dpkg
     # calls tar internally with the -p flag, preserving file permissions.
@@ -8,5 +7,8 @@ _tryDpkgDeb() {
     # We instead only use dpkg-deb to extract the tarfile containing the files
     # we want from the .deb, then finish extracting with tar directly.
     mkdir root
-    dpkg-deb --fsys-tarfile "$curSrc" | tar --extract --directory=root
+    dpkg-deb --fsys-tarfile "$curSrc" | tar --extract --directory=root || {
+      rmdir root
+      return 1
+    }
 }
