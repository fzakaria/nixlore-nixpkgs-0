From: "DoM" <lukacsdominik1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flow-control: Fix update.sh
Date: Fri, 18 Jul 2025 18:17:01 +0000
Message-ID: <426453.patch.3d80e1944537@nixpkgs.nixlore.dev>
In-Reply-To: <426453@nixpkgs.nixlore.dev>
References: <426453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426453/commits/3d80e1944537fac8e4808380d608efd8e395a07c
X-GitHub-Login: dominik-lukacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing wget
Update package name
mv result of zon2nix
---
 pkgs/by-name/fl/flow-control/update.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flow-control/update.sh b/pkgs/by-name/fl/flow-control/update.sh
index 4016cee25a7d..b5e7ec080c68 100755
--- a/pkgs/by-name/fl/flow-control/update.sh
+++ b/pkgs/by-name/fl/flow-control/update.sh
@@ -3,17 +3,17 @@
 
 latest_tag=$(list-git-tags --url=https://github.com/neurocyte/flow | sed 's/^v//' | tail -n 1)
 
-update-source-version flow-editor "$latest_tag"
+update-source-version flow-control "$latest_tag"
 
 mkdir -p src/syntax
 
 wget "https://raw.githubusercontent.com/neurocyte/flow/v${latest_tag}/build.zig.zon"
 wget -P src/syntax "https://raw.githubusercontent.com/neurocyte/flow/v${latest_tag}/src/syntax/build.zig.zon"
 
-nix --extra-experimental-features 'nix-command flakes' run github:Cloudef/zig2nix#zon2nix -- build.zig.zon >pkgs/by-name/fl/flow-editor/build.zig.zon.nix
+nix --extra-experimental-features 'nix-command flakes' run github:Cloudef/zig2nix#zon2nix -- build.zig.zon >pkgs/by-name/fl/flow-control/build.zig.zon.nix
 
 # strip file protocol
-sed -i '\|file = unpackZigArtifact { inherit name; artifact = /. + path; };|d' pkgs/by-name/fl/flow-editor/build.zig.zon.nix
-nixfmt pkgs/by-name/fl/flow-editor/build.zig.zon.nix
+sed -i '\|file = unpackZigArtifact { inherit name; artifact = /. + path; };|d' pkgs/by-name/fl/flow-control/build.zig.zon.nix
+nixfmt pkgs/by-name/fl/flow-control/build.zig.zon.nix
 
 rm -rf build.zig.zon build.zig.zon2json-lock src/
