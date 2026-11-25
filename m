From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable SECURITY_NETWORK_XFRM
Date: Wed, 25 Nov 2026 06:30:09 +0000
Message-ID: <592856.patch.43fb7a9a6c86@nixpkgs.nixlore.dev>
In-Reply-To: <592856@nixpkgs.nixlore.dev>
References: <592856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592856/commits/43fb7a9a6c86cd5e0ce85def03fc585ab1e41d5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stock NixOS kernels already enable SELinux, SECURITY_NETWORK, and XFRM,
so this is the only missing piece for SELinux labeled IPsec. Since it's
a bool option it can't be built as a module, so using labeled IPsec
currently requires a custom kernel build.

Debian, Ubuntu, Fedora, and Arch all enable it by default.

(cherry picked from commit 4f8535c66401a0ce94f70163fe9b9fdbf82ae33e)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3d7e5a2159e6..3ef913b68ebb 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -814,6 +814,9 @@ let
       # This does not have any effect if a program does not support it
       SECURITY_LANDLOCK = yes;
 
+      # XFRM (IPsec) security hooks for SELinux labeled IPsec
+      SECURITY_NETWORK_XFRM = yes;
+
       # IPE (Integrity Policy Enforcement) - LSM that can enforce file integrity based on
       # fs-verity measurements or dm-verity. Useful for verified boot and immutable /nix/store.
       SECURITY_IPE = whenAtLeast "6.12" yes;
