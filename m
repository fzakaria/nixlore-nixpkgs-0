From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: move to by-name
Date: Sat, 14 Feb 2026 09:21:45 +0000
Message-ID: <490333.patch.de77404a5c78@nixpkgs.nixlore.dev>
In-Reply-To: <490333@nixpkgs.nixlore.dev>
References: <490333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490333/commits/de77404a5c7825ebd1fab9d534e43f6f6cf42378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vllm/package.nix | 1 +
 pkgs/top-level/all-packages.nix  | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/vl/vllm/package.nix

diff --git a/pkgs/by-name/vl/vllm/package.nix b/pkgs/by-name/vl/vllm/package.nix
new file mode 100644
index 000000000000..a314606519aa
--- /dev/null
+++ b/pkgs/by-name/vl/vllm/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication vllm
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 827f13df3a5b..dc03f500abe3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7716,8 +7716,6 @@ with pkgs;
     hdf5 = hdf5.override { usev110Api = true; };
   };
 
-  vllm = with python3Packages; toPythonApplication vllm;
-
   vte-gtk4 = vte.override {
     gtkVersion = "4";
   };
