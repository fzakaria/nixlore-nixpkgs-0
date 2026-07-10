From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ustream-ssl: add strictDeps and structuredAttrs
Date: Fri, 10 Jul 2026 00:12:22 +0000
Message-ID: <540149.patch.bd451aa8ab25@nixpkgs.nixlore.dev>
In-Reply-To: <540149@nixpkgs.nixlore.dev>
References: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149/commits/bd451aa8ab254b3f942f3757379eac4cf6d84b65
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ustream-ssl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/ustream-ssl/default.nix b/pkgs/development/libraries/ustream-ssl/default.nix
index cbd30f972fb1..a7511f5bf090 100644
--- a/pkgs/development/libraries/ustream-ssl/default.nix
+++ b/pkgs/development/libraries/ustream-ssl/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation {
     hash = "sha256-IC5740+1YT3TDayath3Md3hdjuml1S1A/OWYd0GxbDc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   preConfigure = ''
     sed -r \
         -e "s|ubox_include_dir libubox/ustream.h|ubox_include_dir libubox/ustream.h HINTS ${libubox-nossl}/include|g" \
