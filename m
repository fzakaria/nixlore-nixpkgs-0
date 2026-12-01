From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: enable upstream tests
Date: Tue, 01 Dec 2026 02:28:22 +0000
Message-ID: <595911.patch.2ed765524d2b@nixpkgs.nixlore.dev>
In-Reply-To: <595911@nixpkgs.nixlore.dev>
References: <595911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595911/commits/2ed765524d2b36c61348765ef40033503ef516bd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpcd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dh/dhcpcd/package.nix b/pkgs/by-name/dh/dhcpcd/package.nix
index ea794291a901..4c8ab580fc7e 100644
--- a/pkgs/by-name/dh/dhcpcd/package.nix
+++ b/pkgs/by-name/dh/dhcpcd/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  doCheck = true;
+
   # Hack to make installation succeed.  dhcpcd will still use /var/lib
   # at runtime.
   installFlags = [
