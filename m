From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchtitan: fix attn-gym 0.0.21 compatibility
Date: Mon, 07 Dec 2026 04:08:38 +0000
Message-ID: <598592.patch.5b6a9a92bcfc@nixpkgs.nixlore.dev>
In-Reply-To: <598592@nixpkgs.nixlore.dev>
References: <598592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598592/commits/5b6a9a92bcfc15a81d7cbde1aa6fcc4c2e45c92c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtitan/default.nix     | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 8f0226fb167b..e424c6b7f6dd 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -48,6 +48,31 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-I3zy0FpOV38S0ZdmIT2FKEMTkfzcAuVmzP7MZ5HILdE=";
   };
 
+  # attn-gym 0.0.21 renamed its cudnn GDN/KDA backend to warpdrive
+  # https://github.com/meta-pytorch/attention-gym/pull/871
+  postPatch = ''
+    substituteInPlace torchtitan/models/common/attn_gym.py \
+      --replace-fail \
+        "impl.cudnn" \
+        "impl.warpdrive" \
+      --replace-fail \
+        "ChunkGdnCudnnPacked" \
+        "ChunkGdnWarpdrivePacked" \
+      --replace-fail \
+        "ChunkKdaCudnn" \
+        "ChunkKdaWarpdrive"
+
+    substituteInPlace torchtitan/models/common/attention/gdn.py \
+      --replace-fail \
+        "ChunkGdnCudnnPacked" \
+        "ChunkGdnWarpdrivePacked"
+
+    substituteInPlace torchtitan/models/common/attention/kda.py \
+      --replace-fail \
+        "ChunkKdaCudnn" \
+        "ChunkKdaWarpdrive"
+  '';
+
   build-system = [
     setuptools
   ];
