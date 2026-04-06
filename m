From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] gccrs{,14,15,16}: init at 14.3.0/15.2.0/16.1.0
Date: Mon, 06 Apr 2026 22:46:54 +0000
Message-ID: <507407.patch.9a17b35f1a68@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/9a17b35f1a682063bda49d2058e3c005b4d8cef3
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/top-level/all-packages.nix | 40 +++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86aaa2256976..161f631a78b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3703,6 +3703,46 @@ with pkgs;
     }
   );
 
+  # Cannot override gcc.cc, as this is built at in earlier stdenv bootstrapping
+  # stage (in the native case), which doesn't have a fully-fledged fetchurl.
+  # fetchurl is required to build cargo, and thus evaluation fails as it cannot
+  # properly build the nativeBuildInputs of gccrs. Replace this with a proper
+  # override when cargo is no longer a dependency of gccrs
+  gccrs = pkgs."gccrs${toString default-gcc-version}";
+
+  gccrs14 = wrapCC (
+    gcc14.cc.override {
+      name = "gccrs";
+      langCC = true; # required for rust.
+      langC = true;
+      langJit = true;
+      langRust = true;
+      profiledCompiler = false;
+    }
+  );
+
+  gccrs15 = wrapCC (
+    gcc15.cc.override {
+      name = "gccrs";
+      langCC = true; # required for rust.
+      langC = true;
+      langJit = true;
+      langRust = true;
+      profiledCompiler = false;
+    }
+  );
+
+  gccrs16 = wrapCC (
+    gcc16.cc.override {
+      name = "gccrs";
+      langCC = true; # required for rust.
+      langC = true;
+      langJit = true;
+      langRust = true;
+      profiledCompiler = false;
+    }
+  );
+
   ghdl-mcode = ghdl.override { backend = "mcode"; };
 
   ghdl-gcc = ghdl.override { backend = "gcc"; };
