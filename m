From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.opensnitch-ebpf: patch to fix build
Date: Tue, 18 Aug 2026 18:07:41 +0000
Message-ID: <554002.patch.a83bcc0f88fb@nixpkgs.nixlore.dev>
In-Reply-To: <554002@nixpkgs.nixlore.dev>
References: <554002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554002/commits/a83bcc0f88fb9902011b0042228aedea96c71dab
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/opensnitch-ebpf/default.nix         |  1 +
 .../define-fentry-in-tracing.patch            | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/os-specific/linux/opensnitch-ebpf/define-fentry-in-tracing.patch

diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
index 663d00ea3a83..3efaa1453e23 100644
--- a/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
+++ b/pkgs/os-specific/linux/opensnitch-ebpf/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/evilsocket/opensnitch/commit/614537c92ec82f54f76a45fb406ad2fb6e6fa618.patch?full_index=1";
       hash = "sha256-FCJfDhgmnm1GXPDaxr+YpVWTRrwBvjVzvGdZSFB6SqQ=";
     })
+    ./define-fentry-in-tracing.patch
   ];
 
   sourceRoot = "${src.name}/ebpf_prog";
diff --git a/pkgs/os-specific/linux/opensnitch-ebpf/define-fentry-in-tracing.patch b/pkgs/os-specific/linux/opensnitch-ebpf/define-fentry-in-tracing.patch
new file mode 100644
index 000000000000..fcfb4313f794
--- /dev/null
+++ b/pkgs/os-specific/linux/opensnitch-ebpf/define-fentry-in-tracing.patch
@@ -0,0 +1,31 @@
+--- a/common_defs.h
++++ b/common_defs.h
+@@ -1,6 +1,8 @@
+ #ifndef OPENSNITCH_COMMON_DEFS_H
+ #define OPENSNITCH_COMMON_DEFS_H
+ 
++#define CC_USING_FENTRY
++
+ #include <linux/sched.h>
+ #include <linux/ptrace.h>
+ #include <linux/byteorder/generic.h>
+diff --git a/ebpf_prog/opensnitch-dns.c b/ebpf_prog/opensnitch-dns.c
+index 13bd9b66..becc30e3 100644
+--- a/opensnitch-dns.c
++++ b/opensnitch-dns.c
+@@ -20,6 +20,7 @@
+ 
+ #define KBUILD_MODNAME "opensnitch-dns"
+ 
++#include "common_defs.h"
+ #include <linux/in.h>
+ #include <linux/in6.h>
+ #include <linux/ptrace.h>
+@@ -27,7 +28,6 @@
+ #include <net/sock.h>
+ #include <uapi/linux/bpf.h>
+ #include <uapi/linux/tcp.h>
+-#include "common_defs.h"
+ #include "bpf_headers/bpf_helpers.h"
+ #include "bpf_headers/bpf_tracing.h"
+ 
