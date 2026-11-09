From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] lilv: enable strictDeps
Date: Mon, 09 Nov 2026 16:53:24 +0000
Message-ID: <585575.patch.3db7315c1d49@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/3db7315c1d49d316f0dfd9c5aff75010e22a11bc
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index c09fa4a379b8..01bfacd280d2 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [ lv2 ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonOption "docs" "disabled")
     # Tests require building a shared library.
