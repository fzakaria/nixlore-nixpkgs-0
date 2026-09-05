From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbpf: enable strictDeps
Date: Sat, 05 Sep 2026 12:21:06 +0000
Message-ID: <560198.patch.eb5ad7f8733a@nixpkgs.nixlore.dev>
In-Reply-To: <560198@nixpkgs.nixlore.dev>
References: <560198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560198/commits/eb5ad7f8733a337b6f391751216e26271b6f2202
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libbpf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
index 39e145b1d5fe..f77fef9210d1 100644
--- a/pkgs/os-specific/linux/libbpf/default.nix
+++ b/pkgs/os-specific/linux/libbpf/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
   makeFlags = [
     "PREFIX=$(out)"
