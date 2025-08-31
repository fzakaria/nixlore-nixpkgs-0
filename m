From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghidra: Provide a stable path to yajsw directory
Date: Sun, 31 Aug 2025 18:37:55 +0000
Message-ID: <438984.patch.e51617d3c50d@nixpkgs.nixlore.dev>
In-Reply-To: <438984@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984/commits/e51617d3c50da6711bee65994debeaf47a7bda26
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The yajsw tool is used to start Ghidra server, but it's not stored in a
stable path since its version number is attached to the directory name,
which might or might not change any time. So, in order to workaround
that for the upcoming NixOS module, create a symlink in the Ghidra
package.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/security/ghidra/build.nix   | 3 +++
 pkgs/tools/security/ghidra/default.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 1ff571a5a7c7..500b92a935fc 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -184,6 +184,9 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "${pkg_path}/support/launch.sh" \
       --set-default NIX_GHIDRAHOME "${pkg_path}/Ghidra" \
       --prefix PATH : ${lib.makeBinPath [ openjdk21 ]}
+
+    # Needed by the Ghidra Server NixOS module. Create a symlink in order to provide a stable path.
+    ln -s "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw-stable-13.12" "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw"
   '';
 
   passthru = {
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index 6bb8195a1949..e0e37fc51b40 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation rec {
 
     wrapProgram "${pkg_path}/support/launch.sh" \
       --prefix PATH : ${lib.makeBinPath [ openjdk21 ]}
+
+    # Needed by the Ghidra Server NixOS module. Create a symlink in order to provide a stable path.
+    ln -s "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw-stable-13.12" "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw"
   '';
 
   meta = {
