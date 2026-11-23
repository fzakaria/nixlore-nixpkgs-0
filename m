From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Remove disabling of use_vaapi on >= 152
Date: Mon, 23 Nov 2026 15:30:20 +0000
Message-ID: <592158.patch.03e686466d9d@nixpkgs.nixlore.dev>
In-Reply-To: <592158@nixpkgs.nixlore.dev>
References: <592158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592158/commits/03e686466d9d6f2893332ea4584358717a6db483
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 152, setting both use_vaapi and use_v4l2_codec is permitted.
Enable use_vaapi on isAarch64 in this case to allow for hardware
decoding on platforms that provide VA-API.

See links:

- https://chromium.googlesource.com/chromium/src/+/8c1f628030183bcf5874245f6c15cbe28ca80036
- https://salsa.debian.org/chromium-team/chromium/-/commit/10a2f522788c10322104cdef59a939fe5f5a3845
---
 pkgs/applications/networking/browsers/chromium/common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 0caa4514e0a0..1f380059c19b 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -1257,9 +1257,13 @@ let
       }
       // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
         # Enable v4l2 video decoder for hardware acceleratation on aarch64:
-        use_vaapi = false;
         use_v4l2_codec = true;
       }
+      // lib.optionalAttrs (stdenv.hostPlatform.isAarch64 && !chromiumVersionAtLeast "152") {
+        # use_vaapi && use_v4l2_codec only permitted since M152
+        # https://chromium-review.googlesource.com/c/chromium/src/+/8061367
+        use_vaapi = false;
+      }
       // {
         use_pulseaudio = true;
         link_pulseaudio = true;
