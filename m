From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: disable libcxx hardening flags
Date: Wed, 19 Nov 2025 14:21:10 +0000
Message-ID: <463199.patch.a55e7e1073f0@nixpkgs.nixlore.dev>
In-Reply-To: <463199@nixpkgs.nixlore.dev>
References: <463199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463199/commits/a55e7e1073f0275e5e6b7b58cc28a696790ccc9d
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libcxxhardeningfast and libcxxhardeingextensive hardening flags
introduced by #442945 add _LIBCPP_HARDENING_MODE definitions to compiler
invocations, but zig already sets it automatically. This causes macro
re-definition warnings (or errors if -Werror is enabled) when compiling
C++ projects with zigStdenv.
---
 pkgs/development/compilers/zig/cc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
index 1768d17542cd..e7b03690738b 100644
--- a/pkgs/development/compilers/zig/cc.nix
+++ b/pkgs/development/compilers/zig/cc.nix
@@ -20,6 +20,10 @@ runCommand "zig-cc-${zig.version}"
     passthru = {
       isZig = true;
       inherit targetPrefix;
+      hardeningUnsupportedFlags = [
+        "libcxxhardeningfast"
+        "libcxxhardeningextensive"
+      ];
     };
 
     inherit zig;
