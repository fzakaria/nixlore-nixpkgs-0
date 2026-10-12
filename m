From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] deviceTree: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:44 +0000
Message-ID: <573073.patch.e4bc7dd9386f@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/e4bc7dd9386f1ebaf5cb6a9a3893abaa5de84f43
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index a40c2d7c355b..6f3606c27cb6 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -39,7 +39,7 @@
     stdenvNoCC.mkDerivation {
       name = "device-tree-overlays";
       nativeBuildInputs = [
-        (python3.pythonOnBuildForHost.withPackages (ps: [ ps.libfdt ]))
+        (python3.withPackages (ps: [ ps.libfdt ]))
       ];
       buildCommand = ''
         python ${./apply_overlays.py} --source ${base} --destination $out --overlays ${writers.writeJSON "overlays.json" overlays'}
