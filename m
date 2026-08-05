From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minimal-bootstrap: drop dead libgcc rpath from the gcc wrapper
Date: Wed, 05 Aug 2026 19:28:03 +0000
Message-ID: <549643.patch.fd7f9ac6335f@nixpkgs.nixlore.dev>
In-Reply-To: <549643@nixpkgs.nixlore.dev>
References: <549643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549643/commits/fd7f9ac6335fe56229a15962dc5e0a96eef257cd
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh    | 2 +-
 pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
index 45720ce02d4a..45c4d3e1245f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrapper.sh
@@ -41,7 +41,7 @@ done
 exec -a "@origname@" @gcc@ -Wl,-dynamic-linker=@dynlinker@ \
   @extraflags@ \
   $extraRpath \
-  -Wl,-rpath,@libc@,-rpath,@libgcc@ \
+  -Wl,-rpath,@libc@ \
   -B@libc@/.. \
   -B@libgcc@ \
   -B@libc@ \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
index c567b0313f08..9007d4aa1604 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
@@ -43,7 +43,7 @@ done
 exec -a "@origname@" @gcc@ -Wl,-dynamic-linker=@dynlinker@ \
   @extraflags@ \
   $extraRpath \
-  -Wl,-rpath,@libc@,-rpath,@libgcc@,-rpath,@libstdcxx@ \
+  -Wl,-rpath,@libc@,-rpath,@libstdcxx@ \
   -I @libstdcxxarchinc@ \
   -I @libstdcxxinc@ \
   -B@libc@/.. \
