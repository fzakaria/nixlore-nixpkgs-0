From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.strings.escapePythonBytes: simplify implementation
Date: Tue, 04 Nov 2025 15:12:54 +0000
Message-ID: <458502.patch.0a1256c09cbd@nixpkgs.nixlore.dev>
In-Reply-To: <458502@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502/commits/0a1256c09cbd4cb56b0b179c8160925b31a9463c
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit simplifies the implementation of
lib.strings.escapePythonBytes by incorporating feedback from the
following review comments:

â€¢ <https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516097137>
â€¢ <https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516100489>
â€¢ <https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516108272>
â€¢ <https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516137122>
â€¢ <https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2516149214>

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 lib/README.md                                 |  2 +-
 lib/all-bytes-except-null.bin                 |  2 +
 .../all-bytes-except-null.bin                 |  2 -
 lib/byte-to-hex-table/default.nix             | 56 -------------------
 lib/strings.nix                               | 29 +++++++++-
 lib/tests/python/default.nix                  |  2 +-
 6 files changed, 31 insertions(+), 62 deletions(-)
 create mode 100644 lib/all-bytes-except-null.bin
 delete mode 100644 lib/byte-to-hex-table/all-bytes-except-null.bin
 delete mode 100644 lib/byte-to-hex-table/default.nix

diff --git a/lib/README.md b/lib/README.md
index 9c356222656e..49c2dd80b017 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -28,7 +28,7 @@ Most files in this directory are definitions of sub-libraries, but there are a f
   - All other files in this directory exist to support the tests
 - [`systems`](systems): The `lib.systems` sub-library, structured into a directory instead of a file due to its complexity
 - [`path`](path): The `lib.path` sub-library, which includes tests as well as a document describing the design goals of `lib.path`
-- [`byte-to-hex-table`](byte-to-hex-table): Helper files for the implementation of `lib.strings.escapePythonBytes`
+- [`all-bytes-except-null.bin`](all-bytes-except-null.bin): Helper file for the implementation of `lib.strings.escapePythonBytes`
 - All other files in this directory are sub-libraries
 
 ### Module system
diff --git a/lib/all-bytes-except-null.bin b/lib/all-bytes-except-null.bin
new file mode 100644
index 000000000000..017b909e8e8e
--- /dev/null
+++ b/lib/all-bytes-except-null.bin
@@ -0,0 +1,2 @@
+	
+ !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~€‚ƒ„…†‡ˆ‰Š‹Œ‘’“”•–—˜™š›œŸ ¡¢£¤¥¦§¨©ª«¬­®¯°±²³´µ¶·¸¹º»¼½¾¿ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖ×ØÙÚÛÜİŞßàáâãäåæçèéêëìíîïğñòóôõö÷øùúûüışÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/all-bytes-except-null.bin b/lib/byte-to-hex-table/all-bytes-except-null.bin
deleted file mode 100644
index 017b909e8e8e..000000000000
--- a/lib/byte-to-hex-table/all-bytes-except-null.bin
+++ /dev/null
@@ -1,2 +0,0 @@
-	
- !"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`abcdefghijklmnopqrstuvwxyz{|}~€‚ƒ„…†‡ˆ‰Š‹Œ‘’“”•–—˜™š›œŸ ¡¢£¤¥¦§¨©ª«¬­®¯°±²³´µ¶·¸¹º»¼½¾¿ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖ×ØÙÚÛÜİŞßàáâãäåæçèéêëìíîïğñòóôõö÷øùúûüışÿ
\ No newline at end of file
diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix
deleted file mode 100644
index 6bba02546e8a..000000000000
--- a/lib/byte-to-hex-table/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-# Generates a lookup table mapping bytes (as single-byte strings) to their
-# hexadecimal representation (as two-character uppercase strings).
-#
-# This is used by lib.strings.escapePythonBytes to convert arbitrary byte
-# sequences into Python bytes literals.
-
-let
-  # Hex digits
-  hexDigits = [
-    "0"
-    "1"
-    "2"
-    "3"
-    "4"
-    "5"
-    "6"
-    "7"
-    "8"
-    "9"
-    "A"
-    "B"
-    "C"
-    "D"
-    "E"
-    "F"
-  ];
-
-  # Generate a two-digit hex string from a number (0-255).
-  toHex =
-    n:
-    let
-      high = n / 16;
-      low = n - (high * 16);
-    in
-    builtins.elemAt hexDigits high + builtins.elemAt hexDigits low;
-
-  # Create a string containing all bytes from 0x01 to 0xFF.
-  # We do this by reading a pre-generated binary file that contains all these bytes.
-  # This is necessary because Nix doesn't provide a way to construct arbitrary
-  # byte values programmatically - we can only work with strings that come from
-  # external sources (files, environment variables, etc.).
-  allBytesFile = ./all-bytes-except-null.bin;
-  allBytes = builtins.readFile allBytesFile;
-
-  # Split the string into individual bytes.
-  byteList = builtins.genList (i: builtins.substring i 1 allBytes) (builtins.stringLength allBytes);
-
-  # Create attribute set mapping each byte to its hex representation.
-  # We know the file contains bytes 0x01 through 0xFF in order.
-  byteAttrs = builtins.genList (i: {
-    name = builtins.elemAt byteList i;
-    value = toHex (i + 1);
-  }) 255;
-
-in
-builtins.listToAttrs byteAttrs
diff --git a/lib/strings.nix b/lib/strings.nix
index 19a381bcb527..fcd4fa55365c 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1544,8 +1544,33 @@ rec {
   escapePythonBytes =
     s:
     let
-      byteToHexTable = import ./byte-to-hex-table;
-      byteToEscapedHex = byte: "\\x${builtins.getAttr byte byteToHexTable}";
+      # Generate a two-digit hex string from a number (0-255).
+      toTwoDigitHexString = n: fixedWidthNumber 2 (lib.trivial.toHexString n);
+
+      # Create a string containing all bytes from 0x01 to 0xFF.
+      # We do this by reading a pre-generated binary file that contains all these bytes.
+      # This is necessary because Nix doesn't provide a way to construct arbitrary
+      # byte values programmatically - we can only work with strings that come from
+      # external sources (files, environment variables, etc.).
+      allBytes = readFile ./all-bytes-except-null.bin;
+
+      # Split the string into individual bytes.
+      byteList = stringToCharacters allBytes;
+
+      # Create attribute set mapping each byte to its hex representation.
+      # We know the file contains bytes 0x01 through 0xFF in order.
+      byteAttrs = genList (i: {
+        name = elemAt byteList i;
+        value = toTwoDigitHexString (i + 1);
+      }) 255;
+      # A lookup table mapping bytes (as single-byte strings) to their
+      # hexadecimal representation (as two-character uppercase strings).
+      #
+      # This is used to convert arbitrary byte sequences into Python bytes
+      # literals.
+      byteToHexTable = builtins.listToAttrs byteAttrs;
+
+      byteToEscapedHex = byte: "\\x" + byteToHexTable.${byte};
 
       argumentWithoutContext = unsafeDiscardStringContext s;
       returnValueWithoutContext = "b'${stringAsChars byteToEscapedHex argumentWithoutContext}'";
diff --git a/lib/tests/python/default.nix b/lib/tests/python/default.nix
index 3d0b7e2c4463..b4c89ad9c340 100644
--- a/lib/tests/python/default.nix
+++ b/lib/tests/python/default.nix
@@ -15,7 +15,7 @@
   lib ? pkgs.lib,
 }:
 let
-  allBytesExceptNullPath = ../../byte-to-hex-table/all-bytes-except-null.bin;
+  allBytesExceptNullPath = ../../all-bytes-except-null.bin;
   allBytesExceptNullData = lib.strings.readFile allBytesExceptNullPath;
   emptyFilePath = ./empty-file.bin;
   emptyFileData = lib.strings.readFile emptyFilePath;
