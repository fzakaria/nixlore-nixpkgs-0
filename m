From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbuspp: fix build for gcc 15
Date: Wed, 24 Dec 2025 10:21:37 +0000
Message-ID: <473824.patch.ae21b3452a23@nixpkgs.nixlore.dev>
In-Reply-To: <473824@nixpkgs.nixlore.dev>
References: <473824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473824/commits/ae21b3452a231f49d2795f3e57d1e7d3f1514591
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbuspp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gd/gdbuspp/package.nix b/pkgs/by-name/gd/gdbuspp/package.nix
index 178de797b65f..5bd0db891709 100644
--- a/pkgs/by-name/gd/gdbuspp/package.nix
+++ b/pkgs/by-name/gd/gdbuspp/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ glib ];
 
+  # fix build for gcc 15
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=free-nonheap-object";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
