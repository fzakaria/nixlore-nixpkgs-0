From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waylock: fix build on aarch64 by using the LLVM backend
Date: Mon, 09 Nov 2026 11:44:19 +0000
Message-ID: <585405.patch.3196df6813be@nixpkgs.nixlore.dev>
In-Reply-To: <585405@nixpkgs.nixlore.dev>
References: <585405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585405/commits/3196df6813be5883d84192e768805eece2151a44
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylock/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
index 0f7f7ca4f6e9..af266733718d 100644
--- a/pkgs/by-name/wa/waylock/package.nix
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -50,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dman-pages"
     "--system"
     "${finalAttrs.deps}"
-  ];
+  ]
+  # self-hosted backend hangs on aarch64
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "-Dllvm" ];
 
   preBuild = ''
     substituteInPlace pam.d/waylock --replace-fail "system-auth" "login"
