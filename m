From: "Giulio Cocconi" <coccogiulio8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sddm: fix display detection bug on Wayland
Date: Fri, 23 Oct 2026 08:37:41 +0000
Message-ID: <577710.patch.8b86d3c989dd@nixpkgs.nixlore.dev>
In-Reply-To: <577710@nixpkgs.nixlore.dev>
References: <577710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577710/commits/8b86d3c989dd6dbf28477698606cc6d7a9ca8259
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch for sddm/sddm#2168
---
 pkgs/applications/display-managers/sddm/unwrapped.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index f199a33f7dc5..9c855d4745b1 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -47,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/sddm/sddm/commit/228778c2b4b7e26db1e1d69fe484ed75c5791c3a.patch";
       hash = "sha256-Okt9LeZBhTDhP7NKBexWAZhkK6N6j9dFkAEgpidSnzE=";
     })
+
+    (fetchpatch {
+      name = "fix-display-wayland.patch";
+      url = "https://github.com/sddm/sddm/commit/da0b64d8e2378c4bce16cbea6cac2ffc89ad1a4a.patch";
+      hash = "sha256-APLtRhnOwsbuhaXBm/JTpYyRnsIRExHjuyeJrNZhNoU=";
+    })
+
   ];
 
   postPatch = ''
