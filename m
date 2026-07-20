From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/62] gst_all_1.gst-plugins-good: fix GStreamer-SA-2026-0022
Date: Mon, 20 Jul 2026 18:53:04 +0000
Message-ID: <543944.patch.3ccc7aca5f42@nixpkgs.nixlore.dev>
In-Reply-To: <543944@nixpkgs.nixlore.dev>
References: <543944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543944/commits/3ccc7aca5f42158f09b799be1ee53c3dd9fe4b6e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: GStreamer-SA-2026-0022
Not-cherry-picked-because: unstable is already on 1.28
---
 pkgs/development/libraries/gstreamer/good/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 27c2381462b8..b40675d820b4 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -108,6 +108,13 @@ stdenv.mkDerivation (finalAttrs: {
       sha256 = "sha256-a8P1YxLNMkYka01+8MhBO+uSzGbR186sumlQk5LuGfY=";
       stripLen = 2;
     })
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/11263
+    (fetchpatch {
+      name = "GStreamer-SA-2026-0022.patch";
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/6db6dd058ebc3607452311b7dc47b0359b40b293.patch";
+      sha256 = "sha256-gaBUpEdZB0PrnI1IR53jtM0kecHpUIzavUdADN1NNlQ=";
+      stripLen = 2;
+    })
   ];
 
   strictDeps = true;
