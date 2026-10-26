From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] beamPackages.mixRelease: replace castore bundle with cacert
Date: Mon, 26 Oct 2026 02:46:16 +0000
Message-ID: <579058.patch.e106df6b9828@nixpkgs.nixlore.dev>
In-Reply-To: <579058@nixpkgs.nixlore.dev>
References: <579058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579058/commits/e106df6b98286890dab99eeec8e8c9766c78f36e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
(cherry picked from commit af769820752c71bea3f5288d7b7e9be6a8dccf31)
---
 pkgs/development/beam-modules/mix-release.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index bbbca0625b44..a72ba6c8e9ae 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -17,6 +17,7 @@
   gnugrep,
   gawk,
   mixBuildDirHook,
+  cacert,
 }@inputs:
 
 {
@@ -165,6 +166,10 @@ stdenv.mkDerivation (
         # writable, thus a copy to the $TEMPDIR is inevitable here.
         export MIX_DEPS_PATH="$TEMPDIR/deps"
         cp --no-preserve=mode -R "${mixFodDeps}" "$MIX_DEPS_PATH"
+
+        if [ -f "$MIX_DEPS_PATH/castore/priv/cacerts.pem" ]; then
+          cp "${cacert}/etc/ssl/certs/ca-bundle.crt" "$MIX_DEPS_PATH/castore/priv/cacerts.pem"
+        fi
       ''}
     ''
     + (attrs.postUnpack or "");
