From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] emacs: apply custom unpackCmd of genericBuild only to *.el file
Date: Mon, 28 Sep 2026 02:02:51 +0000
Message-ID: <567720.patch.6bb86f699a1e@nixpkgs.nixlore.dev>
In-Reply-To: <567720@nixpkgs.nixlore.dev>
References: <567720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567720/commits/6bb86f699a1ef9cc82983347ac0b43af9f1b3847
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This custom unpackCmd is only meant to be applied to files like
  /nix/store/hash-foo.el
but it was mistakenly also applied to dirs with similar names.

This patch fixes that.
---
 .../editors/emacs/build-support/generic.nix      | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index d0124876c6b2..b8f7314a516d 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -38,12 +38,16 @@ lib.extendMkDerivation {
         args.unpackCmd or ''
           case "$curSrc" in
             *.el)
-              # keep original source filename without the hash
-              local filename=$(basename "$curSrc")
-              filename="''${filename:33}"
-              cp $curSrc $filename
-              chmod +w $filename
-              sourceRoot="."
+              if [ -f "$curSrc" ]; then
+                # keep original source filename without the hash
+                local filename=$(basename "$curSrc")
+                filename="''${filename:33}"
+                cp $curSrc $filename
+                chmod +w $filename
+                sourceRoot="."
+              else
+                _defaultUnpack "$curSrc"
+              fi
               ;;
             *)
               _defaultUnpack "$curSrc"
