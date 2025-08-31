From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghidra: Rewrite Ghidra server config file path in scripts
Date: Sun, 31 Aug 2025 18:37:56 +0000
Message-ID: <438984.patch.9d776cf1bfd4@nixpkgs.nixlore.dev>
In-Reply-To: <438984@nixpkgs.nixlore.dev>
References: <438984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438984/commits/9d776cf1bfd49ccdb639fb956ab388a92682a80f
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two scripts are used to administrate the Ghidra server, but the
path to the server configuration file is hard-coded and points to the
example config from the package, which is read-only and may not be
edited by the NixOS module. So, rewrite the path to the /etc directory,
where the NixOS module can put files.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/security/ghidra/build.nix   | 7 +++++++
 pkgs/tools/security/ghidra/default.nix | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 500b92a935fc..e04d1915f93d 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -187,6 +187,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Needed by the Ghidra Server NixOS module. Create a symlink in order to provide a stable path.
     ln -s "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw-stable-13.12" "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw"
+
+    # Rewrite hard-coded path to Ghidra server config file
+    # to what works for the NixOS module.
+    substituteInPlace "$out/lib/ghidra/server/ghidraSvr" \
+      --replace-fail "\''${SCRIPT_DIR}/server.conf" "/etc/ghidra-server.conf"
+    substituteInPlace "$out/lib/ghidra/server/svrAdmin" \
+      --replace-fail "\''${SCRIPT_DIR}/server.conf" "/etc/ghidra-server.conf"
   '';
 
   passthru = {
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index e0e37fc51b40..72402ea67a59 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -73,6 +73,13 @@ stdenv.mkDerivation rec {
 
     # Needed by the Ghidra Server NixOS module. Create a symlink in order to provide a stable path.
     ln -s "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw-stable-13.12" "$out/lib/ghidra/Ghidra/Features/GhidraServer/data/yajsw"
+
+    # Rewrite hard-coded path to Ghidra server config file
+    # to what works for the NixOS module.
+    substituteInPlace "$out/lib/ghidra/server/ghidraSvr" \
+      --replace-fail "\''${SCRIPT_DIR}/server.conf" "/etc/ghidra-server.conf"
+    substituteInPlace "$out/lib/ghidra/server/svrAdmin" \
+      --replace-fail "\''${SCRIPT_DIR}/server.conf" "/etc/ghidra-server.conf"
   '';
 
   meta = {
