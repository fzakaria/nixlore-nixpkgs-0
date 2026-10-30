From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] embree: fix source hash
Date: Fri, 30 Oct 2026 19:51:56 +0000
Message-ID: <581109.patch.0d606096a2bc@nixpkgs.nixlore.dev>
In-Reply-To: <581109@nixpkgs.nixlore.dev>
References: <581109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581109/commits/0d606096a2bc5e7d926e430b6e1e963b1c04f207
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 4.3.3 -> 4.4.0 bump (c1bbd741e009) kept the 4.3.3 source hash, so
substituters have been serving the 4.3.3 sources as embree 4.4.0, and
fetching v4.4.0 from scratch fails with a hash mismatch:

  nix-build -A embree.src --check

Set the hash of the actual v4.4.0 tarball. Not applicable to master,
where the 4.4.1 bump (a8c0bac9bd) replaced the hash.

Not-cherry-picked-because: master already has embree 4.4.1 with a correct hash (a8c0bac9bd)
---
 pkgs/by-name/em/embree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/embree/package.nix b/pkgs/by-name/em/embree/package.nix
index a33161a6e4da..f603b89d7528 100644
--- a/pkgs/by-name/em/embree/package.nix
+++ b/pkgs/by-name/em/embree/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "embree";
     repo = "embree";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bHVokEfnTW2cJqx3Zz2x1hIH07WamPAVFY9tiv6nHd0=";
+    hash = "sha256-vgtN7bdFQShRcvuGyuf+gIu/vIEvayQCeXMqlejxi7M=";
   };
 
   postPatch = ''
