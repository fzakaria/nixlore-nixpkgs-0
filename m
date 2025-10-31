From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos-extension: Set build-dir during nixos-install
Date: Fri, 31 Oct 2025 04:57:27 +0000
Message-ID: <457154.patch.8a3b9d1893a2@nixpkgs.nixlore.dev>
In-Reply-To: <457154@nixpkgs.nixlore.dev>
References: <457154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457154/commits/8a3b9d1893a27c7e37f083cbc48190677555f61b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/modules/nixos/main.py                         | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 85e259d42d11..261a03cc9a8c 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -797,7 +797,16 @@ def run():
             "nixos-install",
             "--no-root-passwd",
             "--root",
-            root_mount_point
+            root_mount_point,
+            # Nix requires its build directory to have no
+            # world-writable parent directories. The chroot store that
+            # nixos-install uses will use the state dir in the chroot
+            # for the build-dir, but the chroot is under /tmp, which
+            # is writable. It doesn't have to be in the chroot though,
+            # so we can just realign it with the host state dir.
+            "--option",
+            "build-dir",
+            "/nix/var/nix/builds",
         ]
     )
 
