From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nordvpn: check built-in kernel modules
Date: Tue, 10 Nov 2026 13:33:02 +0000
Message-ID: <586090.patch.e0d624d2b1c2@nixpkgs.nixlore.dev>
In-Reply-To: <586090@nixpkgs.nixlore.dev>
References: <586090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586090/commits/e0d624d2b1c24fb75f91e78559cec13065c3883c
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/nordvpn.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 18d9c5be17d7..4259d332807b 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -166,8 +166,13 @@
       def verify_kernel_modules_loaded(self):
         lines = self.machine.succeed("lsmod").splitlines()
         loaded = {line.split()[0] for line in lines[1:] if line.strip()}
+        # Built-in modules (e.g. tun on aarch64) never show up in lsmod.
+        builtin = self.machine.succeed(
+          "cat /run/booted-system/kernel-modules/lib/modules/$(uname -r)/modules.builtin"
+        ).splitlines()
+        loaded |= {line.rsplit("/", 1)[-1].removesuffix(".ko") for line in builtin if line.strip()}
         for module in KERNEL_MODULES:
-          assert module in loaded, f"expected kernel module {module} to be loaded, got {loaded}"
+          assert module in loaded, f"expected kernel module {module} to be loaded or built in, got {loaded}"
 
       def verify_nordvpnd_process_ownership(self):
         pid = self.machine.succeed("pidof nordvpnd").strip()
