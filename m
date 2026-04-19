From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osm-gps-map: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 19 Apr 2026 19:42:15 +0000
Message-ID: <511538.patch.405accbb19bb@nixpkgs.nixlore.dev>
In-Reply-To: <511538@nixpkgs.nixlore.dev>
References: <511538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511538/commits/405accbb19bb4cdf2096e347a6db38dd213d9986
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm-gps-map/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
index 9a7755a399f0..02569cbc83f5 100644
--- a/pkgs/by-name/os/osm-gps-map/package.nix
+++ b/pkgs/by-name/os/osm-gps-map/package.nix
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gtk-doc
