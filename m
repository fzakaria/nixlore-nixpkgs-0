From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage: mark package as linux only
Date: Mon, 26 Oct 2026 15:00:20 +0000
Message-ID: <579260.patch.e848df58cbcb@nixpkgs.nixlore.dev>
In-Reply-To: <579260@nixpkgs.nixlore.dev>
References: <579260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579260/commits/e848df58cbcba9f61a183cd3fac373908215c475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither on 26.05 nor unstable it seems to build for darwin. Mark it accordingly.

(cherry picked from commit 2bb87b7c2361265e5e04b635e3d1436cbafbae87)
---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 3f424754a547..de6f2bc51364 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -112,6 +112,7 @@ let
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
         mainProgram = "garage";
+        platforms = lib.platforms.linux;
       };
     };
 in
