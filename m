From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages.bintools-unwrapped: inherit `meta.teams` from `llvm`
Date: Mon, 08 Jun 2026 22:07:04 +0000
Message-ID: <529690.patch.1e688f13244a@nixpkgs.nixlore.dev>
In-Reply-To: <529690@nixpkgs.nixlore.dev>
References: <529690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529690/commits/1e688f13244ae676ae6ab53583504f8436745dc5
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bintools.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
index 64d165a0f21f..afa512a86a75 100644
--- a/pkgs/development/compilers/llvm/common/bintools.nix
+++ b/pkgs/development/compilers/llvm/common/bintools.nix
@@ -23,6 +23,9 @@ runCommand "${pname}-${version}"
       inherit targetPrefix;
       inherit llvm lld;
     };
+    meta = {
+      inherit (llvm.meta) teams;
+    };
   }
   ''
     mkdir -p $out/bin
