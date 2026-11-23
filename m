From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ebpf-headers: set `pname` and `version`
Date: Mon, 23 Nov 2026 10:22:23 +0000
Message-ID: <592057.patch.bd869851bcf6@nixpkgs.nixlore.dev>
In-Reply-To: <592057@nixpkgs.nixlore.dev>
References: <592057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592057/commits/bd869851bcf68e3cb3384bf5d103a181c992e072
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/ebpf-headers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/ebpf-headers.nix b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
index 559f237d62d2..428df7dbca66 100644
--- a/pkgs/os-specific/linux/kernel/ebpf-headers.nix
+++ b/pkgs/os-specific/linux/kernel/ebpf-headers.nix
@@ -9,6 +9,8 @@
 # machine even when the kernel targets another architecture.
 runCommand "linux-${kernel.version}-ebpf-headers"
   {
+    pname = "ebpf-headers";
+    inherit (kernel) version;
     nativeBuildInputs = [ bpftools ];
 
     passthru = {
