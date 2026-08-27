From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/systemd-confinement: fix probe collision on shared mounts
Date: Thu, 27 Aug 2026 20:11:45 +0000
Message-ID: <557150.patch.6976a6d1fadf@nixpkgs.nixlore.dev>
In-Reply-To: <557150@nixpkgs.nixlore.dev>
References: <557150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557150/commits/6976a6d1fadf1e63eebe59c9627c62bf5b8818fd
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The writability probe touched and unlinked a fixed filename, so
concurrently probing units collided in shared mounts, e.g.
/dev/hugepages. Use a per-process filename instead.

Assisted-by: Claude:claude-fable-5
---
 nixos/tests/systemd-confinement/checkperms.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-confinement/checkperms.py b/nixos/tests/systemd-confinement/checkperms.py
index 3c7ba279a3d2..3fecc9f2e884 100644
--- a/nixos/tests/systemd-confinement/checkperms.py
+++ b/nixos/tests/systemd-confinement/checkperms.py
@@ -45,7 +45,8 @@ class Accessibility(IntEnum):
         elif path.is_dir():
             writable = True
 
-            dummy_file = path / 'can_i_write'
+            # Concurrent probes collide in shared mounts like /dev/hugepages.
+            dummy_file = path / f'can_i_write.{os.getpid()}'
             try:
                 dummy_file.touch()
             except OSError as e:
