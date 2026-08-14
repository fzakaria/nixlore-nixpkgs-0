From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] foomatic-db-engine: move `curl` to `nativeBuildInputs`
Date: Fri, 14 Aug 2026 13:41:02 +0000
Message-ID: <552653.patch.11a214a10649@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/11a214a1064901615f0e840b8ca36f6c8ff0351c
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...in preparation of `strictDeps`.

Without doing so, this error would arise:

> checking for wget... no
> checking for curl... no
> configure: error: "cannot find wget or curl.  You need to install at least one"

(Unfortunatelly, nixfmt reindents all `buildInputs`.)
---
 .../by-name/fo/foomatic-db-engine/package.nix | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index b2179b863663..f2868e5431a1 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -37,26 +37,25 @@ perlPackages.buildPerlPackage rec {
     perlPackages.XMLLibXML
   ];
 
-  buildInputs = [
-    curl
-  ]
-  # provide some "cups-*" commands to `foomatic-{configure,printjob}`
-  # so that they can manage a local cups server (add queues, add jobs...)
-  ++ lib.optionals withCupsAccess [
-    cups
-    cups-filters
-  ]
-  # the commands `foomatic-{configure,getpjloptions}` need
-  # netcat if they are used to query or alter a network
-  # printer via AppSocket/HP JetDirect protocol
-  ++ lib.optional withSocketAccess netcat-gnu
-  # `foomatic-configure` can be used to access printers that are
-  # shared via the SMB protocol, but it needs the `smbclient` binary
-  ++ lib.optional withSMBAccess samba;
+  buildInputs =
+    # provide some "cups-*" commands to `foomatic-{configure,printjob}`
+    # so that they can manage a local cups server (add queues, add jobs...)
+    lib.optionals withCupsAccess [
+      cups
+      cups-filters
+    ]
+    # the commands `foomatic-{configure,getpjloptions}` need
+    # netcat if they are used to query or alter a network
+    # printer via AppSocket/HP JetDirect protocol
+    ++ lib.optional withSocketAccess netcat-gnu
+    # `foomatic-configure` can be used to access printers that are
+    # shared via the SMB protocol, but it needs the `smbclient` binary
+    ++ lib.optional withSMBAccess samba;
 
   nativeBuildInputs = [
     autoconf
     automake
+    curl
     file
     makeWrapper
   ];
