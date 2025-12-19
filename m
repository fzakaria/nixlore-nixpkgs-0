From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfutil: add libusb1 to LD_LIBRARY_PATH
Date: Fri, 19 Dec 2025 10:08:14 +0000
Message-ID: <472340.patch.1f0814b6e683@nixpkgs.nixlore.dev>
In-Reply-To: <472340@nixpkgs.nixlore.dev>
References: <472340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472340/commits/1f0814b6e683d792162e9f98d655a88b1ef4a1c2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise it's not found at runtime (and also doesn't become part of the
closure)
---
 pkgs/by-name/nr/nrfutil/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 0001d94b374c..a8866b96c9cc 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -115,6 +115,7 @@ symlinkJoin {
           ''--prefix PATH : "$out/bin"''
           ''--prefix PATH : "$out"/lib/nrfutil-npm''
           ''--prefix PATH : "$out"/lib/nrfutil-nrf5sdk-tools''
+          ''--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libusb1 ]}''
           ''--set NRF_JLINK_DLL_PATH '${segger-jlink-headless}'/lib/libjlinkarm.so''
           ''--set NRFUTIL_BLE_SNIFFER_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-shim''
           ''--set NRFUTIL_BLE_SNIFFER_HCI_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-hci-shim''
