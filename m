From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] tzpfms: fix aarch64 and cross build
Date: Fri, 14 Nov 2025 19:52:12 +0000
Message-ID: <461679.patch.65edf55b3bb5@nixpkgs.nixlore.dev>
In-Reply-To: <461679@nixpkgs.nixlore.dev>
References: <461679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461679/commits/65edf55b3bb5e5a3828f0e3f092d588cde12d816
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzpfms/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tz/tzpfms/package.nix b/pkgs/by-name/tz/tzpfms/package.nix
index ca7d55d612bb..43461f674b3a 100644
--- a/pkgs/by-name/tz/tzpfms/package.nix
+++ b/pkgs/by-name/tz/tzpfms/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalPackage: {
       --replace-fail "-flto" "" \
       --replace-fail "out/" "$out/" \
       --replace-fail "ln -f" "ln -sf"
+    substituteInPlace src/bin/zfs-tpm-list.cpp \
+      --replace-fail "none     = -1," "none     = (char)-1,"
   '';
 
   dontInstall = true;
