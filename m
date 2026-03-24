From: "Mitchell Allain" <allain.mitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt_12: 12.0.0 -> 12.1.0
Date: Tue, 24 Mar 2026 16:31:01 +0000
Message-ID: <503095.patch.bfa190d87a88@nixpkgs.nixlore.dev>
In-Reply-To: <503095@nixpkgs.nixlore.dev>
References: <503095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503095/commits/bfa190d87a8849c006e4c7c7ee84f012b4739ae7
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes clang-tidy failure when processing files including fmt/std.h
with clang 19+ (fmtlib/fmt#4552). The issue was caused by incorrect
consteval behavior triggered during CMake's __run_co_compile mechanism.

https://github.com/fmtlib/fmt/blob/12.1.0/ChangeLog.md
---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 281acff35b35..3b9a89e670f4 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -99,7 +99,7 @@ in
   };
 
   fmt_12 = generic {
-    version = "12.0.0";
-    hash = "sha256-AZDmIeU1HbadC+K0TIAGogvVnxt0oE9U6ocpawIgl6g=";
+    version = "12.1.0";
+    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
   };
 }
