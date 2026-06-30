From: "Neila" <neilaspace@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Enable strictDeps and structuredAttrs to pass nixpkgs-vet check
Date: Tue, 30 Jun 2026 11:40:58 +0000
Message-ID: <537020.patch.28f6b97d6993@nixpkgs.nixlore.dev>
In-Reply-To: <537020@nixpkgs.nixlore.dev>
References: <537020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537020/commits/28f6b97d6993949e84408d5ac16ab6dbcc6f2126
X-GitHub-Login: neila-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmcl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xm/xmcl/package.nix b/pkgs/by-name/xm/xmcl/package.nix
index 1fc6c83a1c1d..f98ba4d5dd45 100644
--- a/pkgs/by-name/xm/xmcl/package.nix
+++ b/pkgs/by-name/xm/xmcl/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
   unpackPhase = "dpkg -x $src ./";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # Tools needed during the build process itself
   nativeBuildInputs = [
     dpkg # Unpacks the deb file
