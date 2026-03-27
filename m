From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-good: add patch for CVE-2026-1940
Date: Fri, 27 Mar 2026 13:10:49 +0000
Message-ID: <504097.patch.581361f55b54@nixpkgs.nixlore.dev>
In-Reply-To: <504097@nixpkgs.nixlore.dev>
References: <504097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504097/commits/581361f55b54bad31f9b5b5e7cdeeef01dc59dfe
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 9c531daf1486..14ffa5cb220e 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -95,6 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./souploader.diff {
       nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
     })
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/10903.patch";
+      hash = "sha256-cXRaK2OjVun5MMlw+MFd6fdUDjxH4NNlYQxu+Hkjgec=";
+      stripLen = 2;
+    })
   ];
 
   strictDeps = true;
