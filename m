From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coreboot-toolchain: fix update script, regenerate sources
Date: Mon, 27 Jul 2026 04:29:47 +0000
Message-ID: <546168.patch.5bc5244abd7c@nixpkgs.nixlore.dev>
In-Reply-To: <546168@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168/commits/5bc5244abd7c4d2cf6d32d6e662a56d3f7384efd
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/stable.nix  | 63 +++++++++++++++++++
 .../tools/misc/coreboot-toolchain/update.sh   | 11 +++-
 2 files changed, 72 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index 008cf2d4e1ed..8bd1d9b1933b 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -42,6 +42,69 @@
       url = "https://github.com/acpica/acpica/releases/download/20251212/acpica-unix-20251212.tar.gz";
     };
   }
+  {
+    name = "lld-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "1lbkcgvypl459inq2ixgcachiawh1lm089rcz4m0ll2jx5g4qlnr";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/lld-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "llvm-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "08fy0xbidf74zwva12w2v3g08iqllx4nazmjyqam18a0vgd2s0nr";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/llvm-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "clang-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "0qma8vjqvdf8q157232ypfnh2vgc1rys90s4v36h7l106zrf7430";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/clang-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "cmake-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "1sadfjmlwqxpql60ar9vx4h58iqqf0k0rfwsl2qfr0cczlh5yww5";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/cmake-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "compiler-rt-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "0adjrk9ny4i17ggaghqsncbd06k0zzmm2ns4b6n0yy71mqhswm6x";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/compiler-rt-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "clang-tools-extra-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "0ac8qb3ajxh9xnlyk71ar599qvbbf0y8lbif2chvi6ph3drpxnvd";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/clang-tools-extra-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "libunwind-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "1g3cqgjh10valgcgq8nna7azglbhxa34ijgdr9ynbpmxqg3avs03";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/libunwind-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "runtimes-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "1f1dfi440035fgzzc79yp4g86xkzi2w0y48xmzjcw6pwrlsrv65n";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/runtimes-21.1.8.src.tar.xz";
+    };
+  }
+  {
+    name = "third-party-21.1.8.src.tar.xz";
+    archive = fetchurl {
+      sha256 = "19zil44f4vs2kq8gq0rchp8iyicbzffwrjgfzagm5sja70j99sbz";
+      url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-21.1.8/third-party-21.1.8.src.tar.xz";
+    };
+  }
   {
     name = "cmake-4.0.3.tar.gz";
     archive = fetchurl {
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
index ca59f795c0b7..ee66a480bb84 100755
--- a/pkgs/development/tools/misc/coreboot-toolchain/update.sh
+++ b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
@@ -14,10 +14,17 @@ src="$(nix-build . --no-out-link -A coreboot-toolchain.i386.src)"
 urls=$("${src}/util/crossgcc/buildgcc" -u)
 
 tmp=$(mktemp)
-echo '{ fetchurl }: [' >"$tmp"
 
+cat <<EOF >>"$tmp"
+{ fetchurl }:
+[
+EOF
+
+# Can have duplicates, which will break build
+duplicates=()
 for url in $urls; do
     name="$(basename "$url")"
+    [[ " ${duplicates[*]} " =~ ${name} ]] && continue || duplicates+=("$name")
     hash="$(nix-prefetch-url "$url")"
 
     cat <<EOF >>"$tmp"
@@ -35,4 +42,4 @@ echo ']' >>"$tmp"
 
 sed -i -e 's/https\:\/\/ftpmirror\.gnu\.org/mirror\:\/\/gnu/g' "$tmp"
 
-mv "$tmp" "${pkg_dir}/sources.nix"
+mv -f "$tmp" "${pkg_dir}/stable.nix"
