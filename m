From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stacer: fix build with cmake 4
Date: Mon, 20 Oct 2025 21:57:30 +0000
Message-ID: <454007.patch.21cdbe19ed05@nixpkgs.nixlore.dev>
In-Reply-To: <454007@nixpkgs.nixlore.dev>
References: <454007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454007/commits/21cdbe19ed0540392b77f1dd73bf161cf3157087
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/tools/system/stacer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
index 05303b472ac9..fd7dc9b4e337 100644
--- a/pkgs/tools/system/stacer/default.nix
+++ b/pkgs/tools/system/stacer/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
   };
 
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=4.0"
+  ];
+
   postPatch = ''
     substituteInPlace stacer/Managers/app_manager.cpp \
       --replace 'qApp->applicationDirPath() + "/translations"' \
