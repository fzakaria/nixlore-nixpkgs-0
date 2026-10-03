From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbsd: enable strictDeps
Date: Sat, 03 Oct 2026 19:06:09 +0000
Message-ID: <569929.patch.1d905655d6da@nixpkgs.nixlore.dev>
In-Reply-To: <569929@nixpkgs.nixlore.dev>
References: <569929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569929/commits/1d905655d6da72c4f30ca4ac4d5ee686016bd23b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbsd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libbsd/package.nix b/pkgs/by-name/li/libbsd/package.nix
index e4e7af96ce99..a8b37e3aa285 100644
--- a/pkgs/by-name/li/libbsd/package.nix
+++ b/pkgs/by-name/li/libbsd/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
   propagatedBuildInputs = [ libmd ];
 
+  strictDeps = true;
+
   patches = [
     # `strtonum(3)` is not available on our default SDK version.
     # https://gitlab.freedesktop.org/libbsd/libbsd/-/issues/30
