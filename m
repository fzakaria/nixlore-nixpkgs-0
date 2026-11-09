From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] kernel/common-config: enable hyperv on i686
Date: Mon, 09 Nov 2026 16:53:11 +0000
Message-ID: <585575.patch.4a97e9ae936c@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/4a97e9ae936c862c0607a4ad203a55edb12670ff
X-GitHub-Login: SigmaSquadron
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
