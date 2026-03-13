From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apache-orc: fix build with protobuf 34
Date: Fri, 13 Mar 2026 05:43:10 +0000
Message-ID: <499475.patch.fc00bcd2f582@nixpkgs.nixlore.dev>
In-Reply-To: <499475@nixpkgs.nixlore.dev>
References: <499475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499475/commits/fc00bcd2f5826ee0f2b840da387d33ccb60b4ae9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Protobuf 34 adds `[[nodiscard]]` to several serialization functions. In
order to avoid these warnings causing build failures, we add handling
for this failure case
---
 pkgs/by-name/ap/apache-orc/package.nix            |  5 +++++
 .../ap/apache-orc/protobuf34-nodiscard.patch      | 15 +++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 86146a938cb6..57d13a92797e 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     # <store path>/bin/ld: <store path>/lib/libabsl_raw_hash-set.so.2601.0.0:
     # error adding symbols: DSO missing from command line
     ./cmake-link-abseil.patch
+
+    # Protobuf 34 adds `[[nodiscard]]` to several serialization functions. In
+    # order to avoid these warnings causing build failures, we add handling for
+    # this failure case.
+    ./protobuf34-nodiscard.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch b/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch
new file mode 100644
index 000000000000..643b7da2aeca
--- /dev/null
+++ b/pkgs/by-name/ap/apache-orc/protobuf34-nodiscard.patch
@@ -0,0 +1,15 @@
+diff --git a/c++/src/ColumnWriter.cc b/c++/src/ColumnWriter.cc
+index 9cdbae0709..d049e91bb1 100644
+--- a/c++/src/ColumnWriter.cc
++++ b/c++/src/ColumnWriter.cc
+@@ -212,7 +212,9 @@
+       }
+     }
+     // write row index to output stream
+-    rowIndex->SerializeToZeroCopyStream(indexStream.get());
++    if (!rowIndex->SerializeToZeroCopyStream(indexStream.get())) {
++      throw std::logic_error("Failed to write index stream.");
++    }
+ 
+     // construct row index stream
+     proto::Stream stream;
