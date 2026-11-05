From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/qemu-vm: propagate qemu exit status
Date: Thu, 05 Nov 2026 13:49:46 +0000
Message-ID: <583618.patch.84202e257cd4@nixpkgs.nixlore.dev>
In-Reply-To: <583618@nixpkgs.nixlore.dev>
References: <583618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583618/commits/84202e257cd4e9d906af3a52f9921a3bf4449114
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes __main__ that was effectively running asyncio.run(None).
---
 .../run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
index 9c37369b1bba..950bbc9e4533 100644
--- a/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
+++ b/nixos/modules/virtualisation/run-virtiofsd-qemu/run_virtiofsd_qemu/__init__.py
@@ -111,10 +111,12 @@ async def amain():
         loop.add_signal_handler(signal.SIGINT, lambda: proc.terminate())
         await proc.communicate()
 
+    return proc.returncode
+
 
 def main():
-    asyncio.run(amain())
+    return asyncio.run(amain())
 
 
 if __name__ == "__main__":
-    asyncio.run(main())
+    exit(main())
