From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] docker-tini: s/init/tini/ in pname
Date: Tue, 23 Sep 2025 16:36:19 +0000
Message-ID: <445579.patch.77c4074f451f@nixpkgs.nixlore.dev>
In-Reply-To: <445579@nixpkgs.nixlore.dev>
References: <445579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445579/commits/77c4074f451ff4e2f027be28c7725be44f9512bc
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker-tini's pname was docker-init which was confusing since
there's a top level docker-init package, and the attr here is
docker-tini
---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 85c5d60af109..2676c2419224 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -113,7 +113,7 @@ let
       });
 
       docker-tini = tini.overrideAttrs {
-        pname = "docker-init";
+        pname = "docker-tini";
         inherit version;
 
         src = fetchFromGitHub {
