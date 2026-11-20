From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cairo: enable strictDeps
Date: Fri, 20 Nov 2026 12:57:10 +0000
Message-ID: <590846.patch.e5a818c07ede@nixpkgs.nixlore.dev>
In-Reply-To: <590846@nixpkgs.nixlore.dev>
References: <590846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590846/commits/e5a818c07ede11257f803f61a0fe34254cff7a47
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cairo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 8c83fcb8aa70..fb386ce70652 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (
     ++ optionals xcbSupport [ libxcb ]
     ++ optional gobjectSupport glib; # TODO: maybe liblzo but what would it be for here?
 
+    strictDeps = true;
+
     mesonFlags = [
       "-Dgtk_doc=true"
 
