From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] docker: use `env`
Date: Tue, 23 Sep 2025 13:53:15 +0000
Message-ID: <445546.patch.3934c379948c@nixpkgs.nixlore.dev>
In-Reply-To: <445546@nixpkgs.nixlore.dev>
References: <445546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445546/commits/3934c379948c755e75ef8797499451aa43dac57e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52ff59d0c6eb0fae101b2200e25e7193b3d5815c)
---
 pkgs/applications/virtualization/docker/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 52fe36b3e7ea..48a9bac4a817 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -232,11 +232,12 @@ let
             runHook postInstall
           '';
 
-          DOCKER_BUILDTAGS =
+          env.DOCKER_BUILDTAGS = toString (
             lib.optionals withSystemd [ "journald" ]
             ++ lib.optionals (!withBtrfs) [ "exclude_graphdriver_btrfs" ]
             ++ lib.optionals (!withLvm) [ "exclude_graphdriver_devicemapper" ]
-            ++ lib.optionals withSeccomp [ "seccomp" ];
+            ++ lib.optionals withSeccomp [ "seccomp" ]
+          );
 
           meta = docker-meta // {
             homepage = "https://mobyproject.org/";
