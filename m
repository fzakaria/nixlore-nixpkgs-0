From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/61] darwin.PowerManagement: fix build with 14.4 SDK
Date: Tue, 30 Sep 2025 01:44:59 +0000
Message-ID: <447364.patch.7b4d6379222b@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/7b4d6379222bfaf613b1b0a85d842d8a36fe2c21
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/PowerManagement/package.nix   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix b/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
index 231d0ffb562f..02dfecec7b9e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
@@ -13,7 +13,8 @@ let
 
     buildCommand = ''
       install -D -t "$out/include/IOKit/pwr_mgt" \
-        '${iokitUser}/pwr_mgt.subproj/IOPMLibPrivate.h'
+        '${iokitUser}/pwr_mgt.subproj/IOPMLibPrivate.h' \
+        '${iokitUser}/pwr_mgt.subproj/IOPMAssertionCategories.h'
     '';
   };
 in
