From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/qemu-common: restore `x86_64-linux` support on `aarch64-darwin`
Date: Sun, 26 Jul 2026 15:46:44 +0000
Message-ID: <545991.patch.6be078b4cf5c@nixpkgs.nixlore.dev>
In-Reply-To: <545991@nixpkgs.nixlore.dev>
References: <545991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545991/commits/6be078b4cf5ccffcb546490d17d9b5392ec1b328
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was accidentally removed in #535511
---
 nixos/lib/qemu-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 91bd426c57dd..da0113fb5d6c 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -52,6 +52,7 @@ rec {
           # Pin virt-11.0 to avoid gic-version=3 that works on MacOS 15+ only.
           # FIXME: Revert to `virt` after minimal supported macos is 15+.
           aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt-11.0,accel=${accel "hvf"} -cpu max";
+          x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine type=q35,accel=${accel "hvf"} -cpu max";
         };
       };
 
