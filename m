From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] gcobol{,15,16}: init at 15.2.0/16.1.0
Date: Mon, 06 Apr 2026 22:46:56 +0000
Message-ID: <507407.patch.e2dbf4d4e1b0@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/e2dbf4d4e1b096bbc8585b051baa0505527a8b4b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 161f631a78b1..8ab4f092f298 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3703,6 +3703,39 @@ with pkgs;
     }
   );
 
+  gcobol = wrapCC (
+    gcc.cc.override {
+      name = "gcobol";
+      langCC = true; # required for cobol.
+      langC = true;
+      langJit = true;
+      langCobol = true;
+      profiledCompiler = false;
+    }
+  );
+
+  gcobol15 = wrapCC (
+    gcc15.cc.override {
+      name = "gcobol";
+      langCC = true; # required for cobol.
+      langC = true;
+      langJit = true;
+      langCobol = true;
+      profiledCompiler = false;
+    }
+  );
+
+  gcobol16 = wrapCC (
+    gcc16.cc.override {
+      name = "gcobol";
+      langCC = true; # required for cobol.
+      langC = true;
+      langJit = true;
+      langCobol = true;
+      profiledCompiler = false;
+    }
+  );
+
   # Cannot override gcc.cc, as this is built at in earlier stdenv bootstrapping
   # stage (in the native case), which doesn't have a fully-fledged fetchurl.
   # fetchurl is required to build cargo, and thus evaluation fails as it cannot
