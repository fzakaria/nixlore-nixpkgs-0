From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot-builder: add leading slash to devicetree path
Date: Mon, 20 Oct 2025 20:24:40 +0000
Message-ID: <453989.patch.e9391c4e7ae3@nixpkgs.nixlore.dev>
In-Reply-To: <453989@nixpkgs.nixlore.dev>
References: <453989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453989/commits/e9391c4e7ae3c314bb57b4c28592e592e3dc643a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index d99c52d50793..90241b92cd5f 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -222,7 +222,7 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
         if machine_id is not None:
             f.write("machine-id %s\n" % machine_id)
         if devicetree is not None:
-            f.write("devicetree %s\n" % devicetree)
+            f.write(f"devicetree /{devicetree}\n")
         f.flush()
         os.fsync(f.fileno())
     tmp_path.rename(entry_file)
