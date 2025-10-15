From: "Victor Fuentes" <victor.fuentes@repl.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-compute-image: add buildMemSize option
Date: Wed, 15 Oct 2025 22:11:26 +0000
Message-ID: <452390.patch.0234fbb0b101@nixpkgs.nixlore.dev>
In-Reply-To: <452390@nixpkgs.nixlore.dev>
References: <452390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452390/commits/0234fbb0b1016a1b996f6cf9eb6a4f322deef77b
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/google-compute-image.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index e1021c755aea..305758756a38 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -57,6 +57,12 @@ in
       '';
     };
 
+    virtualisation.googleComputeImage.buildMemSize = mkOption {
+      type = types.int;
+      default = 1024;
+      description = "Memory size (in MiB) for the temporary VM used to build the image.";
+    };
+
     virtualisation.googleComputeImage.contents = mkOption {
       type = with types; listOf attrs;
       default = [ ];
@@ -129,6 +135,7 @@ in
       inherit (cfg) contents;
       partitionTableType = if cfg.efi then "efi" else "legacy";
       inherit (config.virtualisation) diskSize;
+      memSize = cfg.buildMemSize;
       inherit config lib pkgs;
     };
 
