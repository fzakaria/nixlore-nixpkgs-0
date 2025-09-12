From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gpu-screen-recorder: remove `cap_sys_nice`, again
Date: Fri, 12 Sep 2025 14:29:29 +0000
Message-ID: <442391.patch.b53dab98c196@nixpkgs.nixlore.dev>
In-Reply-To: <442391@nixpkgs.nixlore.dev>
References: <442391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442391/commits/b53dab98c19604f212f8934dd3ed300ed30126df
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now breaks portal capture again, and should have been removed when updating to 5.5.6.
---
 nixos/modules/programs/gpu-screen-recorder.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 156123de7a38..5a9401943dfe 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -34,12 +34,6 @@ in
       capabilities = "cap_sys_admin+ep";
       source = "${package}/bin/gsr-kms-server";
     };
-    security.wrappers."gpu-screen-recorder" = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_sys_nice+ep";
-      source = "${package}/bin/gpu-screen-recorder";
-    };
   };
 
   meta.maintainers = with lib.maintainers; [ timschumi ];
