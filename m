From: "Heyang Qin" <heyangqin@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia-container-toolkit: add rprivate to default mountOptions
Date: Tue, 12 May 2026 22:39:59 +0000
Message-ID: <519569.patch.5b11898166b0@nixpkgs.nixlore.dev>
In-Reply-To: <519569@nixpkgs.nixlore.dev>
References: <519569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519569/commits/5b11898166b0d9d4470aa663983fe32eccf4445f
X-GitHub-Login: HeyangQin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mounts injected via hardware.nvidia-container-toolkit.mounts default to
'bind' without 'rprivate', while the mounts nvidia-ctk cdi generate
emits all carry rprivate (since NVIDIA/nvidia-container-toolkit#980).
On a host where / is in a shared peer group (the systemd default), a
user-supplied directory mount inherits that group, and any per-file
rbind under it propagates to the host on the bind syscall before its
own rprivate is applied. With a Bidirectional hostPath elsewhere in
the pod this compounds on each container restart until runc create
hits ENOSPC at fs.mount-max.

Fixes #519565
---
 .../services/hardware/nvidia-container-toolkit/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index 1a1365c5d420..19e7d7a608e8 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -31,6 +31,10 @@
               "nosuid"
               "nodev"
               "bind"
+              # Match nvidia-ctk's own generated mounts (NVIDIA/nvidia-container-toolkit#980):
+              # without rprivate, a user-supplied directory mount inherits the host's
+              # shared peer group, and per-file rbinds under it propagate back to the host.
+              "rprivate"
             ];
             type = lib.types.listOf lib.types.str;
             description = "Mount options.";
