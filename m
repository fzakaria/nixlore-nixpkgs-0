From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] glitchtip: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:36 +0000
Message-ID: <583437.patch.6c89ea910a2c@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/6c89ea910a2cb2ee09d3a32a932c3bc7bd94bda1
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/gl/glitchtip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index dfafb5fb6c85..a8af415f41cf 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -16,6 +16,8 @@ let
       django = final.django_6;
       django-allauth-async = final.callPackage ./django-allauth-async.nix { };
       glitchtip-rust = final.callPackage ./glitchtip-rust.nix { };
+      # Necessary until glitchtip works with mcp 2.x
+      mcp = final.mcp_1;
     };
   };
 
