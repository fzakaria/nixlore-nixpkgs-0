From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moreutils: decrease priority
Date: Fri, 02 Jan 2026 17:31:12 +0000
Message-ID: <476310.patch.dda7058603c9@nixpkgs.nixlore.dev>
In-Reply-To: <476310@nixpkgs.nixlore.dev>
References: <476310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476310/commits/dda7058603c9745643b4d2b612d39f5c056077ad
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/469882
---
 pkgs/tools/misc/moreutils/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
index 8ff9aa80d4ea..a239fee834e8 100644
--- a/pkgs/tools/misc/moreutils/default.nix
+++ b/pkgs/tools/misc/moreutils/default.nix
@@ -6,8 +6,8 @@
   libxslt,
   docbook-xsl,
   docbook_xml_dtd_44,
-  perlPackages,
   makeWrapper,
+  parallel, # for its priority
   perl, # for pod2man
   cctools,
   gitUpdater,
@@ -64,5 +64,9 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.all;
     license = lib.licenses.gpl2Plus;
+
+    # If somebody explicitly installs GNU parallel, they probably want
+    # its parallel executable instead of moreutils'.
+    priority = (parallel.meta.priority or lib.meta.defaultPriority) + 1;
   };
 }
