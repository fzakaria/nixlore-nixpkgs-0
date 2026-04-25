From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdukify: fix v260 always add pefile
Date: Sat, 25 Apr 2026 23:33:43 +0000
Message-ID: <513520.patch.ab1bf56b1a2b@nixpkgs.nixlore.dev>
In-Reply-To: <513520@nixpkgs.nixlore.dev>
References: <513520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513520/commits/ab1bf56b1a2bf8c7ff9749af99be5091e567b586
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With systemd 260 enabling `withUkify` for systemd always requires adding
`pefile` to nativeBuildInputs. See
https://github.com/systemd/systemd/commit/582d499e32e75beb5428366d48504cb207cbc7ae

fixes: #513346
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index fb6d62843ea7..f7a88532d3e6 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -316,7 +316,7 @@ stdenv.mkDerivation (finalAttrs: {
         jinja2
       ]
       ++ lib.optional withEfi ps.pyelftools
-      ++ lib.optional (withUkify && finalAttrs.finalPackage.doCheck) ps.pefile
+      ++ lib.optional withUkify ps.pefile
     ))
   ]
   ++ lib.optionals withLibBPF [
