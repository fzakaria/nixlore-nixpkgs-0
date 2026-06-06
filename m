From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmfs-tools: drop
Date: Sat, 06 Jun 2026 06:11:31 +0000
Message-ID: <528671.patch.1690513ba891@nixpkgs.nixlore.dev>
In-Reply-To: <528671@nixpkgs.nixlore.dev>
References: <528671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528671/commits/1690513ba89155d4c0df514002e989acc7e3575a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on unsupported fuse2 and unmaintained upstream.
---
 pkgs/by-name/vm/vmfs-tools/package.nix | 49 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/vm/vmfs-tools/package.nix

diff --git a/pkgs/by-name/vm/vmfs-tools/package.nix b/pkgs/by-name/vm/vmfs-tools/package.nix
deleted file mode 100644
index b8ce3cd60d99..000000000000
--- a/pkgs/by-name/vm/vmfs-tools/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  asciidoc,
-  docbook_xsl,
-  fuse,
-  libuuid,
-  libxslt,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vmfs-tools";
-  version = "0.2.5.20160116";
-
-  src = fetchFromGitHub {
-    owner = "glandium";
-    repo = "vmfs-tools";
-    rev = "4ab76ef5b074bdf06e4b518ff6d50439de05ae7f";
-    sha256 = "14y412ww5hxk336ils62s3fwykfh6mx1j0iiaa5cwc615pi6qvi4";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    docbook_xsl
-    libxslt
-    pkg-config
-  ];
-
-  buildInputs = [
-    fuse
-    libuuid
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    install -Dm444 -t $out/share/doc/vmfs-tools AUTHORS LICENSE README TODO
-  '';
-
-  meta = {
-    description = "FUSE-based VMFS (vmware) file system tools";
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    inherit (finalAttrs.src.meta) homepage;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 860584e73a64..3bdd32269999 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2249,6 +2249,7 @@ mapAliases {
   vistafonts-cht = throw "'vistafonts-cht' has been renamed to/replaced by 'vista-fonts-cht'"; # Converted to throw 2025-10-27
   vkBasalt = throw "'vkBasalt' has been renamed to/replaced by 'vkbasalt'"; # Converted to throw 2025-10-27
   vkdt-wayland = throw "'vkdt-wayland' has been renamed to/replaced by 'vkdt'"; # Converted to throw 2025-10-27
+  vmfs-tools = throw "'vmfs-tools' has been removed as it depends on unsupported fuse2 and is unmaintained upstream"; # Added 2026-06-07
   vokoscreen = throw "'vokoscreen' has been replaced by vokoscreen-ng"; # Added 2025-10-21
   volk_2 = throw "'volk_2' has been removed after not being used by any package for a long time"; # Added 2025-10-25
   volnoti = throw "'volnoti' has been removed due to lack of maintenance upstream. Consider using 'rumno' instead."; # Added 2024-12-04
