From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] nixos/qemu-vm: keep parent fds open when spawning QEMU
Date: Tue, 17 Nov 2026 10:50:16 +0000
Message-ID: <589460.patch.30272f1d1f46@nixpkgs.nixlore.dev>
In-Reply-To: <589460@nixpkgs.nixlore.dev>
References: <589460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589460/commits/30272f1d1f46421de2788123714922a0e24253cb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because in qemu-vm.nix we pass path in smbios as `<()`

```
"-smbios type=11,path=<(echo 'io.systemd.credential.binary:${name}='; base     64 -w0 '${cred.source}')"
```

Fixes all the tests that need `virtualisation.credentials`.
---
 .../run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 74177acbd5a4..1ecb3b2dece5 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -105,7 +105,7 @@ async def amain():
             )
         )
 
-        proc = await asyncio.create_subprocess_exec(*qemu_args)
+        proc = await asyncio.create_subprocess_exec(*qemu_args, close_fds=False)
         loop = asyncio.get_running_loop()
         loop.add_signal_handler(signal.SIGTERM, lambda: proc.terminate())
         loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
