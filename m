From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualboxKvm: mark as broken
Date: Wed, 22 Oct 2025 07:16:16 +0000
Message-ID: <454467.patch.a9ba0af96148@nixpkgs.nixlore.dev>
In-Reply-To: <454467@nixpkgs.nixlore.dev>
References: <454467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454467/commits/a9ba0af96148ada4d131a9a033823f97bf00c7c1
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch does not apply on the latest version of Virtualbox.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 9132fe88ce71..e14bb5b95d0b 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -425,5 +425,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "VirtualBox";
+    # Patch is not compatible with the current version of Virtualbox
+    broken = enableKvm;
   };
 })
