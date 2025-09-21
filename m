From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd-boot: fsync() copied files
Date: Sun, 21 Sep 2025 13:16:49 +0000
Message-ID: <444960.patch.85c7452e8043@nixpkgs.nixlore.dev>
In-Reply-To: <444960@nixpkgs.nixlore.dev>
References: <444960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444960/commits/85c7452e80432755c7db64cc87afa5168e3fceda
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since mkstemp() gives us a file descriptor, we may as well call fsync().
---
 .../boot/loader/systemd-boot/systemd-boot-builder.py       | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 0a22375f1109..d99c52d50793 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -65,9 +65,10 @@ class SystemIdentifier(NamedTuple):
 
 def copy_if_not_exists(source: Path, dest: Path) -> None:
     if not dest.exists():
-        _hdl, tmpfile = tempfile.mkstemp(dir=dest.parent, prefix=dest.name)
-        shutil.copyfile(source, tmpfile)
-        shutil.move(tmpfile, dest)
+        tmpfd, tmppath = tempfile.mkstemp(dir=dest.parent, prefix=dest.name, suffix='.tmp.')
+        shutil.copyfile(source, tmppath)
+        os.fsync(tmpfd)
+        shutil.move(tmppath, dest)
 
 
 def generation_dir(profile: str | None, generation: int) -> Path:
