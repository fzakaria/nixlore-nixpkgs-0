From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsndfile: add patches for CVE-2024-50612, CVE-2026-37555
Date: Wed, 21 Oct 2026 10:34:07 +0000
Message-ID: <576771.patch.0da8007a77b2@nixpkgs.nixlore.dev>
In-Reply-To: <576771@nixpkgs.nixlore.dev>
References: <576771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576771/commits/0da8007a77b22cc120821e13e97a915ff697d35e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 91d5f8b1e1343fc25cda7dcbbe4079b0a102c9c9)
---
 pkgs/by-name/li/libsndfile/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index 9fadf930ba0e..8bb867883e3e 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -43,6 +43,28 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/libsndfile/libsndfile/commit/2251737b3b175925684ec0d37029ff4cb521d302.patch";
       hash = "sha256-LaeptEicnjpVBExlK4dNMlN8+AAJhW8dIvemF6S4W2M=";
     })
+    # Fix an out-of-bounds read in `vorbis_analysis_wrote` (CVE-2024-50612)
+    # https://github.com/libsndfile/libsndfile/pull/1045
+    (fetchpatch {
+      name = "CVE-2024-50612.patch";
+      url = "https://github.com/libsndfile/libsndfile/commit/4755f5bd7854611d92ad0f1295587b439f9950ba.patch";
+      hash = "sha256-PtDNAOxzy0f6YmK84uznh+3qQF3bbbKeZTNCs0I7lXA=";
+    })
+    # Fix integer overflows in the IMA ADPCM codec.
+    # The first patch fixes the AIFF path and is a part of the CVE-2022-33065 fixes.
+    # The second patch fixes the WAV and close paths (CVE-2026-37555).
+    # https://github.com/libsndfile/libsndfile/pull/979
+    (fetchpatch {
+      name = "ima-adpcm-int-overflow-aiff.patch";
+      url = "https://github.com/libsndfile/libsndfile/commit/9a829113c88a51e57c1e46473e90609e4b7df151.patch";
+      hash = "sha256-gUCNPSj/F5M9QhkSPwhFV7r0tm9eIWSzEltWtIp/3cE=";
+    })
+    # https://github.com/libsndfile/libsndfile/pull/1123
+    (fetchpatch {
+      name = "CVE-2026-37555.patch";
+      url = "https://github.com/libsndfile/libsndfile/commit/cdadf9a65fdc1f28da9d235eb443d5f5e57010d2.patch";
+      hash = "sha256-GxyE9rYHFVT0RXjHYzHyrooqboa9SZKIR8kw1oEHffI=";
+    })
   ];
 
   nativeBuildInputs = [
