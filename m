From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] lib.systems.parse: add ARM64EC cpu type
Date: Fri, 04 Dec 2026 15:37:09 +0000
Message-ID: <597544.patch.8dee148e3529@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/8dee148e352904fd33e3949e1082ad82c6bc1164
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Windows uses ARM64EC to mix ARM64 and x86_64 code in the same process.
The “EC” stands for “emulation compatibile”.

See: https://learn.microsoft.com/en-us/windows/arm/arm64ec
---
 lib/systems/parse.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 39539142cb8c..0b0bfea69adb 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -204,6 +204,14 @@ rec {
         version = "8";
         arch = "armv8-a";
       };
+      arm64ec = {
+        bits = 64;
+        significantByte = littleEndian;
+        family = "arm"; # Per https://learn.microsoft.com/en-us/windows/arm/arm64ec, Windows treats ARM64EC as x86_64.
+        version = "8";
+        arch = "armv8-a";
+        subArch = "arm64ec";
+      };
       aarch64_be = {
         bits = 64;
         significantByte = bigEndian;
