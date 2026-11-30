From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing: enable strictDeps, __structuredAttrs
Date: Mon, 30 Nov 2026 19:06:54 +0000
Message-ID: <595733.patch.3a95fe32c3a5@nixpkgs.nixlore.dev>
In-Reply-To: <595733@nixpkgs.nixlore.dev>
References: <595733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595733/commits/3a95fe32c3a58537f78a6e903dda62a9d134c570
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/we/webrtc-audio-processing/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
index 4038bde5548f..98318defcdc1 100644
--- a/pkgs/by-name/we/webrtc-audio-processing/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     (abseil-cpp.override { cxxStandard = "17"; })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   mesonFlags =
     lib.lists.optional (!stdenv.hostPlatform.isAarch64) "-Dneon=disabled"
     ++ lib.lists.optional (stdenv.hostPlatform.isi686) "-Dinline-sse=false";
