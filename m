From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] minimal-bootstrap.libstdcxx: build with proper thread support
Date: Fri, 04 Dec 2026 17:51:26 +0000
Message-ID: <597588.patch.2c6599dd619e@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/2c6599dd619e756fa5ffa2921af6c71e58b42216
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gcc built by minimal-bootstrap was unable to build c++ programs
using `std::mutex` and similar, as libstdc++ didn't define
`_GLIBCXX_HAS_GTHREADS` and several of the standard library threading
features were thus compiled out.

from what we can tell, this is a product of doing standalone builds in
the gcc-ng style, as the files from the libgcc source tree aren't in the
place that libstdc++ expects. fix that by copying the relevant header
for posix threads into the place where the build process expects it.

similar to the hack in the top-level gcc-ng, which has much more (llm?)
explanation:
https://github.com/NixOS/nixpkgs/blob/f85528482aeb8dfa659c91ff3514ecf0913fbba5/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix#L189-L216.
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
index 7253d888d6f3..83f899f22d67 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libstdcxx.nix
@@ -107,6 +107,9 @@ bash.runCommand "${pname}-${common.version}"
       *) echo "Multiple dynamic linkers found for platform '${hostPlatform.config}'.";;
     esac
 
+    mkdir -p libgcc
+    cp "$out/libgcc/gthr-posix.h" libgcc/gthr-default.h
+
     mkdir build; cd build
     export CFLAGS="-O0 -B${binutils}/bin -B${libc}/lib -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-dynamic-linker=$dynamicLinker"
     export CXXFLAGS="-O0 -B${binutils}/bin -B${libc}/lib -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}${lib.optionalString staticLibgcc " -static-libgcc"} -Wl,-dynamic-linker=$dynamicLinker"
