From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: enable strictDeps
Date: Sun, 29 Nov 2026 02:17:07 +0000
Message-ID: <594846.patch.36ca02a249cf@nixpkgs.nixlore.dev>
In-Reply-To: <594846@nixpkgs.nixlore.dev>
References: <594846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594846/commits/36ca02a249cf55fb7f1f80b38c993d17357c5b3b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e1c676f60207..2373e6b60b24 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -283,6 +283,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ (lib.optional withMan "man");
   separateDebugInfo = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   hardeningDisable = lib.optionals withLibBPF [
     # breaks clang -target bpf; should be fixed to not use
