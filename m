From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/37] linux/common-config: disable Tyr
Date: Tue, 10 Nov 2026 21:22:02 +0000
Message-ID: <586412.patch.49764154fa06@nixpkgs.nixlore.dev>
In-Reply-To: <586412@nixpkgs.nixlore.dev>
References: <586412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586412/commits/49764154fa060edf77b686a05425df901a40f864
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tyr is the RiiR version of Panthor, for the Arm Malix GPUs. It's
currently in a WIP state:
https://rust-for-linux.com/tyr-gpu-driver#what-is-the-current-status-of-the-driver

Disabling it to prevent any conflict with Panthor as they're using the
same compatibles.

Tyr has been introduced on the 6.18 kernel, gating accordingly:
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=cf4fd52e323604ccfa8390917593e1fb965653ee

Related to:

- https://github.com/AsahiLinux/linux/issues/673
- https://github.com/nix-community/nixos-apple-silicon/pull/582
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 06daa5200f42..cdd73b3b85ca 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -607,6 +607,10 @@ let
       DRM_NOVA = whenAtLeast "6.16" no;
 
       ANDROID_BINDER_IPC_RUST = whenAtLeast "7.4" yes;
+
+      # Do not enable Tyr yet, it's stil WIP. It might conflict with
+      # Panthor. aarch64 only, that's a Mali GPU driver.
+      DRM_TYR = lib.mkIf stdenv.hostPlatform.isAarch64 (whenAtLeast "6.18" no);
     };
 
     sound = {
