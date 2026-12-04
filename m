From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lilv: enable strictDeps
Date: Fri, 04 Dec 2026 14:55:06 +0000
Message-ID: <597530.patch.3db7315c1d49@nixpkgs.nixlore.dev>
In-Reply-To: <597530@nixpkgs.nixlore.dev>
References: <597530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597530/commits/3db7315c1d49d316f0dfd9c5aff75010e22a11bc
X-GitHub-Login: SFrijters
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
