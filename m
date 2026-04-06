From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ga68: init at 16.1.0
Date: Mon, 06 Apr 2026 22:46:58 +0000
Message-ID: <507407.patch.1dc67a2ba78d@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/1dc67a2ba78d48aa7b62767ff887a8c6e37e141b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ab4f092f298..aebdbbaeb04f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3776,6 +3776,22 @@ with pkgs;
     }
   );
 
+  # Currently the algol68 frontend is only supported on gcc16+
+  # When gcc16 becomes the default gcc version, replace with a gcc.cc.override
+  # like above
+  ga68 = ga68_16;
+
+  ga68_16 = wrapCC (
+    gcc16.cc.override {
+      name = "ga68";
+      langC = true;
+      langCC = true;
+      langJit = true;
+      langAlgol68 = true;
+      profiledCompiler = false;
+    }
+  );
+
   ghdl-mcode = ghdl.override { backend = "mcode"; };
 
   ghdl-gcc = ghdl.override { backend = "gcc"; };
