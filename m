From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0
Date: Mon, 28 Jul 2025 14:48:57 +0000
Message-ID: <429110.patch.d99faf6a2616@nixpkgs.nixlore.dev>
In-Reply-To: <429110@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110/commits/d99faf6a26163fce2646aef7fe0988b540cc2830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jul 28 14:52:27 krypton vmsvc[733]: [critical] [guestStoreClient] [733] GuestStoreGetLibExportFunctions: dlopen failed: libguestStoreClient.so.0: cannot open shared object file: No such file or directory
---
 pkgs/by-name/op/open-vm-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 626934935e04..64cd802b6c33 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -134,6 +134,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace services/plugins/vix/foundryToolsDaemon.c \
      --replace-fail "/usr/bin/vmhgfs-fuse" "${placeholder "out"}/bin/vmhgfs-fuse" \
      --replace-fail "/bin/mount" "${util-linux}/bin/mount"
+
+    substituteInPlace lib/guestStoreClientHelper/guestStoreClient.c \
+      --replace-fail "libguestStoreClient.so.0" "$out/lib/libguestStoreClient.so.0"
   '';
 
   configureFlags = [
