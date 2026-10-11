From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/93] linuxPackages.systemd: build against the kernel's BTF
Date: Sun, 11 Oct 2026 13:59:28 +0000
Message-ID: <572819.patch.73761ef73de7@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/73761ef73de7465d9328199fc13c8ad7deeac03f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose a systemd per kernel package set, compiled with that kernel's
ebpf-headers, so it observes the kernel it will run on.

This choice has been discussed on the NixOS systemd Matrix chat for
months, taking feedback also from the systemd team on the question.
---
 pkgs/top-level/linux-kernels.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index ddbbfcd5eace..58411c8d7c34 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -229,6 +229,12 @@ in
           inherit kernel;
         };
 
+        # systemd compiled against this kernel's BTF, so its BPF programs
+        # (nsresourced/mountfsd, networkd) match the kernel that will run.
+        systemd = pkgs.systemd.override {
+          vmlinux-btf = self.ebpf-headers;
+        };
+
         inherit (kernel) stdenv; # in particular, use the same compiler by default
 
         # to help determine module compatibility
