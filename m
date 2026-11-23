From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.docling-serve: let it discover nvidia GPU
Date: Mon, 23 Nov 2026 14:00:42 +0000
Message-ID: <592139.patch.6587c81deecf@nixpkgs.nixlore.dev>
In-Reply-To: <592139@nixpkgs.nixlore.dev>
References: <592139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592139/commits/6587c81deecf12da7c91c7daf5bbc9ec8d2d531f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/docling-serve.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/docling-serve.nix b/nixos/modules/services/misc/docling-serve.nix
index d98446c30b33..8f4971522697 100644
--- a/nixos/modules/services/misc/docling-serve.nix
+++ b/nixos/modules/services/misc/docling-serve.nix
@@ -101,6 +101,13 @@ in
         PrivateTmp = true;
         DynamicUser = true;
         DevicePolicy = "closed";
+        DeviceAllow = lib.optionals config.cudaSupport [
+          "char-nvidia rw"
+          "char-nvidia-uvm rw"
+          "char-nvidia-frontend rw"
+          "char-nvidia-caps rw"
+          "char-nvidiactl rw"
+        ];
         LockPersonality = true;
         PrivateUsers = true;
         ProtectHome = true;
