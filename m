From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libimobiledevice: validate AFC packet lengths
Date: Sun, 01 Nov 2026 16:55:12 +0000
Message-ID: <581834.patch.47f1a4402c35@nixpkgs.nixlore.dev>
In-Reply-To: <581834@nixpkgs.nixlore.dev>
References: <581834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581834/commits/47f1a4402c35fc4c80315c31b6ffb9d8701ff3df
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: mirdukkkkk <karmulav@gmail.com>
Assisted-by: ChatGPT (OpenAI GPT-5.6 Luna)

libimobiledevice: add mirdukkkkk as maintainer
---
 .../0001-afc-validate-packet-lengths.patch    | 33 +++++++++++++++++++
 pkgs/by-name/li/libimobiledevice/package.nix  | 11 +++++--
 2 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/li/libimobiledevice/0001-afc-validate-packet-lengths.patch

diff --git a/pkgs/by-name/li/libimobiledevice/0001-afc-validate-packet-lengths.patch b/pkgs/by-name/li/libimobiledevice/0001-afc-validate-packet-lengths.patch
new file mode 100644
index 000000000000..79477fb31e97
--- /dev/null
+++ b/pkgs/by-name/li/libimobiledevice/0001-afc-validate-packet-lengths.patch
@@ -0,0 +1,33 @@
+diff --git a/src/afc.c b/src/afc.c
+index c7eed5c..7cc2008 100644
+--- a/src/afc.c
++++ b/src/afc.c
+@@ -256,6 +256,12 @@ static afc_error_t afc_receive_data(afc_client_t client, char **bytes, uint32_t
+ 		debug_info("Invalid AFCPacket header received!");
+ 		return AFC_E_OP_HEADER_INVALID;
+ 	}
++	if (header.entire_length < sizeof(AFCPacket)
++		|| header.this_length > header.entire_length
++		|| header.entire_length - sizeof(AFCPacket) > UINT32_MAX) {
++		debug_info("Invalid AFCPacket length received!");
++		return AFC_E_OP_HEADER_INVALID;
++	}
+ 	if ((header.this_length == header.entire_length)
+ 		&& header.entire_length == sizeof(AFCPacket)) {
+ 		debug_info("Empty AFCPacket received!");
+@@ -267,10 +273,13 @@ static afc_error_t afc_receive_data(afc_client_t client, char **bytes, uint32_t
+ 
+ 	debug_info("received AFC packet, full len=%lld, this len=%lld, operation=0x%llx", header.entire_length, header.this_length, header.operation);
+ 
+-	entire_len = (uint32_t)header.entire_length - sizeof(AFCPacket);
+-	this_len = (uint32_t)header.this_length - sizeof(AFCPacket);
++	entire_len = (uint32_t)(header.entire_length - sizeof(AFCPacket));
++	this_len = (uint32_t)(header.this_length - sizeof(AFCPacket));
+ 
+ 	buf = (char*)malloc(entire_len);
++	if (!buf) {
++		return AFC_E_NO_MEM;
++	}
+ 	if (this_len > 0) {
+ 		recv_len = 0;
+ 		service_receive(client->parent, buf, this_len, &recv_len);
diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
index 9320772113f8..9adb48150c9a 100644
--- a/pkgs/by-name/li/libimobiledevice/package.nix
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -2,11 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   openssl,
-  libgcrypt,
   libplist,
   libtasn1,
   libtatsu,
@@ -26,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SWWsa7asCXpcz80VNhxoePWr74QY8SP0byGSCp+nGG0=";
   };
 
+  patches = [
+    ./0001-afc-validate-packet-lengths.patch
+  ];
+
   preAutoreconf = ''
     export RELEASE_VERSION=${finalAttrs.version}
   '';
@@ -75,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    maintainers = with lib.maintainers; [
+      RossComputerGuy
+      mirdukkkkk
+    ];
   };
 })
