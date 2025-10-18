From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] moarvm: use versionCheckHook
Date: Sat, 18 Oct 2025 20:05:57 +0000
Message-ID: <453309.patch.6f60da05c42a@nixpkgs.nixlore.dev>
In-Reply-To: <453309@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309/commits/6f60da05c42aab8193c553776e70925a9589c3b7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/moarvm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
index a42cbf2e4cf3..3507e52a10ac 100644
--- a/pkgs/development/interpreters/rakudo/moarvm.nix
+++ b/pkgs/development/interpreters/rakudo/moarvm.nix
@@ -4,6 +4,7 @@
   perl,
   pkg-config,
   stdenv,
+  versionCheckHook,
   zstd,
 }:
 
@@ -42,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--pkgconfig=${lib.getExe pkg-config}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "VM with adaptive optimization and JIT compilation, built for Rakudo";
     homepage = "https://moarvm.org";
