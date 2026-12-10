From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/34] nixos/run-qemu: make empty-disk-image creation & virtiofsd startup run concurrently
Date: Thu, 10 Dec 2026 02:44:23 +0000
Message-ID: <600131.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/4a99cdd38ca86109f7f20adf3dedd3f1a3243484
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../run-qemu/run_qemu/__init__.py             | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
index 877a70df37d9..5d3242010958 100644
--- a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
@@ -193,18 +193,19 @@ async def amain():
 
         settings.virtiofs_dir.mkdir(exist_ok=True, parents=True)
 
-    await asyncio.gather(
-        *(
-            create_empty_disk_image(Path(f"empty{idx}.qcow2"), size)
-            for idx, size in enumerate(settings.empty_disk_images)
-        )
-    )
-
     async with AsyncExitStack() as virtiofsds:
         await asyncio.gather(
             *(
-                virtiofsds.enter_async_context(virtiofsd(settings.virtiofs_dir, *defin))
-                for defin in settings.virtiofsds
+                *(
+                    create_empty_disk_image(Path(f"empty{idx}.qcow2"), size)
+                    for idx, size in enumerate(settings.empty_disk_images)
+                ),
+                *(
+                    virtiofsds.enter_async_context(
+                        virtiofsd(settings.virtiofs_dir, *defin)
+                    )
+                    for defin in settings.virtiofsds
+                ),
             )
         )
 
