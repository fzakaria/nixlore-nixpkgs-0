From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aws-ofi-nccl: run upstream unit tests
Date: Tue, 27 Oct 2026 21:51:12 +0000
Message-ID: <579809.patch.917450eae9b9@nixpkgs.nixlore.dev>
In-Reply-To: <579809@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809/commits/917450eae9b90a3c32c04a570add65c149570cee
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 21 of 22 pass. gdrcopy skips because it needs a GPU.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 58b210e49553..edb4d71f832c 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-libfabric=${libfabric}"
   ];
 
+  doCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
