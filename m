From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rocmPackages.hipblaslt: add zstd to nativeBuildInputs
Date: Sun, 12 Oct 2025 00:48:06 +0000
Message-ID: <451188.patch.987e5a274971@nixpkgs.nixlore.dev>
In-Reply-To: <451188@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188/commits/987e5a27497173b8d6fa5a11efa7fa4b57b849c3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this zstd compression of msgpack .dats silently failed
---
 pkgs/development/rocm-modules/6/hipblaslt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
index 8e68e0f9e623..61328d5cd867 100644
--- a/pkgs/development/rocm-modules/6/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
@@ -136,6 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     ninja
     rocm-smi
+    zstd
   ];
 
   buildInputs = [
