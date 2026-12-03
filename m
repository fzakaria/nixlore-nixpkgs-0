From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kernel/common-config: enable hyperv on i686
Date: Thu, 03 Dec 2026 18:39:19 +0000
Message-ID: <597165.patch.4a97e9ae936c@nixpkgs.nixlore.dev>
In-Reply-To: <597165@nixpkgs.nixlore.dev>
References: <597165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597165/commits/4a97e9ae936c862c0607a4ad203a55edb12670ff
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index bbada3339efd..133d4a7c4b50 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -572,7 +572,11 @@ let
       }
       //
         lib.optionalAttrs
-          (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux")
+          (
+            stdenv.hostPlatform.system == "x86_64-linux"
+            || stdenv.hostPlatform.system == "i686-linux"
+            || stdenv.hostPlatform.system == "aarch64-linux"
+          )
           {
             # Enable Hyper-V guest stuff
             HYPERV = whenAtLeast "6.18" yes;
