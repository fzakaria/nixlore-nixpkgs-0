From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh{,_hpn,_gssapi}: use PAM_RHOST patch from fedora
Date: Sun, 03 Aug 2025 20:09:28 +0000
Message-ID: <430737.patch.f3e587d3c671@nixpkgs.nixlore.dev>
In-Reply-To: <430737@nixpkgs.nixlore.dev>
References: <430737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430737/commits/f3e587d3c671942f605f0705a979faefe431a3a9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See upstream PR: https://github.com/openssh/openssh-portable/pull/388
This patch avoids a massive slowdown when logging into VMs with systemd-ssh-generator.

See this commit for why this is needed: https://src.fedoraproject.org/rpms/openssh/c/8fb8f02a0d20c36145d00309f91356e4552ebcd3
---
 pkgs/tools/networking/openssh/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 67b850d55a9b..e50c61057c30 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -59,6 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+    # Don't set PAM_RHOST to "UNKNOWN" when used with vsock and systemd-ssh-generator, as it causes a massive slowdown in login
+    # Upstream PR: https://github.com/openssh/openssh-portable/pull/388
+    # See this commit for why this is needed: https://src.fedoraproject.org/rpms/openssh/c/8fb8f02a0d20c36145d00309f91356e4552ebcd3
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/openssh/raw/f6e9920c49b0edd039dc9b0e3de1b39a6650387e/f/0047-openssh-9.6p1-pam-rhost.patch";
+      hash = "sha256-AXyETs5Qylvz3C/hZX7M+mnf/1PcxE3RxQxrBnubgVI=";
+    })
   ]
   ++ extraPatches;
 
