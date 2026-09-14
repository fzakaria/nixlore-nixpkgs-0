From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexusmods-app: stop infinite recursion in tests
Date: Mon, 14 Sep 2026 17:49:09 +0000
Message-ID: <563281.patch.3a99b816babd@nixpkgs.nixlore.dev>
In-Reply-To: <563281@nixpkgs.nixlore.dev>
References: <563281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563281/commits/3a99b816babd87e4d0fe0d96999bf391dd53291f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e007033d88a8123643bf0b74dd25fafeb80fe4a)
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 67f424342b6a..ebf0b46de215 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -188,6 +188,7 @@ buildDotnetModule (finalAttrs: {
     app = finalAttrs.finalPackage.overrideAttrs {
       pname = "${finalAttrs.pname}-tested";
       doCheck = true;
+      passthru.tests = { };
     };
   };
 
