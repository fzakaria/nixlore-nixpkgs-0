From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] garage: mark package as linux only
Date: Sat, 24 Oct 2026 16:54:09 +0000
Message-ID: <578387.patch.2bb87b7c2361@nixpkgs.nixlore.dev>
In-Reply-To: <578387@nixpkgs.nixlore.dev>
References: <578387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578387/commits/2bb87b7c2361265e5e04b635e3d1436cbafbae87
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither on 26.05 nor unstable it seems to build for darwin. Mark it accordingly.
---
 pkgs/tools/filesystems/garage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index d4045f22d8c7..d32b883a72e1 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -111,6 +111,7 @@ let
         knownVulnerabilities = (lib.optional eol "Garage version ${version} is EOL");
         inherit broken;
         mainProgram = "garage";
+        platforms = lib.platforms.linux;
       };
     };
 in
