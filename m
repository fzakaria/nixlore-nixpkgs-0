From: "KPCCoiL" <4506345+KPCCoiL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _4th: fix editor for 64bit systems
Date: Sat, 16 May 2026 08:30:44 +0000
Message-ID: <520756.patch.3dbbca0371ad@nixpkgs.nixlore.dev>
In-Reply-To: <520756@nixpkgs.nixlore.dev>
References: <520756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520756/commits/3dbbca0371adce474db6c3cce87d06e1853df310
X-GitHub-Login: KPCCoiL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use headers in `sources/include{32, 64}` to fix the builtin editor, as suggested by `README`.
The problem is described in the FAQ section of the [manual](https://thebeez.home.xs4all.nl/4tH/4tHmanual.pdf).
Although the manual suggests regenerating the headers (section 27.8), the required headers seem to be already in the distirbution.
---
 pkgs/by-name/_4/_4th/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/_4/_4th/package.nix b/pkgs/by-name/_4/_4th/package.nix
index b0a291f9f761..325b497f082d 100644
--- a/pkgs/by-name/_4/_4th/package.nix
+++ b/pkgs/by-name/_4/_4th/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
+  preBuild = ''
+    cp sources/include${if stdenv.hostPlatform.is64bit then "64" else "32"}/* sources/
+    make -C sources clean
+  '';
+
   makeFlags = [
     "-C sources"
     "CC:=$(CC)"
