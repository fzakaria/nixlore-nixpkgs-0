From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linux: add x32 subarchitecture for x86_64-linux
Date: Sat, 20 Jun 2026 14:27:22 +0000
Message-ID: <533626.patch.dc64e86d4432@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/dc64e86d4432f76a24dc1e276222a8a3cba510de
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 91bea44bf1a7..d169e0fb2611 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1610,6 +1610,9 @@ let
 
         # Enable Intel Turbo Boost Max 3.0
         INTEL_TURBO_MAX_3 = yes;
+
+        # Enable the x32 subarchitecture for compatible programs
+        X86_X32_ABI = yes;
       }
       // lib.optionalAttrs (stdenv.hostPlatform.isPower64) {
         # avoid driver/FS trouble arising from unusual page size
