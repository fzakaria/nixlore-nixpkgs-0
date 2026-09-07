From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpaper: enable strictDeps
Date: Mon, 07 Sep 2026 22:02:05 +0000
Message-ID: <561054.patch.6d5884d31c62@nixpkgs.nixlore.dev>
In-Reply-To: <561054@nixpkgs.nixlore.dev>
References: <561054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561054/commits/6d5884d31c62a22a4b529e41ea3da9788889cd24
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpaper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpaper/package.nix b/pkgs/by-name/li/libpaper/package.nix
index 71c6f5326aeb..025602807463 100644
--- a/pkgs/by-name/li/libpaper/package.nix
+++ b/pkgs/by-name/li/libpaper/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   # The configure script of libpaper is buggy: it uses AC_SUBST on a headerfile
   # to compile sysconfdir into the library. Autoconf however defines sysconfdir
   # as "${prefix}/etc", which is not expanded by AC_SUBST so libpaper will look
