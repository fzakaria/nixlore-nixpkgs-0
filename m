From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wcc: src: don't deep clone
Date: Mon, 01 Dec 2025 16:00:33 +0000
Message-ID: <466865.patch.b218c13ea482@nixpkgs.nixlore.dev>
In-Reply-To: <466865@nixpkgs.nixlore.dev>
References: <466865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466865/commits/b218c13ea4821ca18f05be90c598049969c4df5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wcc builds fine without deep cloning.
The reason to add it from commit 9f23f493b705
("wcc: 0.0.7-unstable-2025-01-13 -> 0.0.7-unstable-2025-04-30")
"had to add deepClone to get submodules to build. I'm not sure why"
no longer holds.

(cherry picked from commit e5a8184d7db5e9271f76016cb1f5c9c0573f0648)
---
 pkgs/by-name/wc/wcc/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index e4e49906cc0b..2f401bffe63e 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -19,8 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "endrazine";
     repo = "wcc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hyelDAsE3IFvUxBqttYW7QmM6NPEa6pOREmawFjW2Q8=";
-    deepClone = true;
+    hash = "sha256-cg8rf8R3xYNJTJhrDfIdVAUR/OOd6JjB0NYHRosUzvU=";
     fetchSubmodules = true;
   };
 
