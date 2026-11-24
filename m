From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] editline: enable strictDeps
Date: Tue, 24 Nov 2026 11:17:56 +0000
Message-ID: <592524.patch.b84fa6198479@nixpkgs.nixlore.dev>
In-Reply-To: <592524@nixpkgs.nixlore.dev>
References: <592524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592524/commits/b84fa6198479957d4a4ab1ca6e2d4a411708fe9b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/editline/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index 9a46aa80f8ea..baec1efa3824 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = lib.optional enableTermcap ncurses;
 
+  strictDeps = true;
+
   makeFlags = lib.optionals stdenv.hostPlatform.isPE [
     "LDFLAGS=-no-undefined"
   ];
