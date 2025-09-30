From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] cocom-tool-set: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:58 +0000
Message-ID: <447520.patch.65a52c1d590f@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/65a52c1d590fc10fc6bab966a3e9e4d373530090
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocom-tool-set/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
index 9ab545e01c4f..0be3f3b9dd57 100644
--- a/pkgs/by-name/co/cocom-tool-set/package.nix
+++ b/pkgs/by-name/co/cocom-tool-set/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  # cocom does $(DESTDIR)/$(libdir) which results in //nix/store/...
+  # on cygwin this is interpreted as a network path.
+  installFlags = lib.optionalString stdenv.buildPlatform.isCygwin "DESTDIR=/.";
+
   autoreconfFlags = "REGEX";
 
   strictDeps = true;
