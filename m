From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openthread-border-router: drop superfluous parts of logs
Date: Sun, 29 Nov 2026 14:45:32 +0000
Message-ID: <595064.patch.ebfe1cd9547b@nixpkgs.nixlore.dev>
In-Reply-To: <595064@nixpkgs.nixlore.dev>
References: <595064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595064/commits/ebfe1cd9547b757343f5ccfbc3499e51b0b31a7d
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the otbr-agent module uses syslog output, which already handles
timestamping and levels as part of the syslog protocol, making the
timestamps and levels formatted in by the binary superfluous.

This change reduces openthread log noise in journalctl significantly.

Unfortunately this is a compile time configuration option and I don't
know if there is a good way to make this change configurable...
---
 pkgs/by-name/op/openthread-border-router/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index 8e308790ef34..281a45bb5c12 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -97,6 +97,12 @@ stdenv.mkDerivation (finalAttrs: {
     # Assistant OTBR add-on.
     (lib.cmakeFeature "OT_RCP_RESTORATION_MAX_COUNT" "2")
 
+    # OpenThread logs go to syslog, which timestamps them and carries the level as the priority.
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" (toString [
+      "-DOPENTHREAD_CONFIG_LOG_PREPEND_UPTIME=0"
+      "-DOPENTHREAD_CONFIG_LOG_PREPEND_LEVEL=0"
+    ]))
+
     # Required by protobuf
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
   ];
