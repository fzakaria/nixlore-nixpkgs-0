From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] shadershark: fix build with GCC 15
Date: Sat, 02 May 2026 12:15:06 +0000
Message-ID: <515858.patch.8099408c8eec@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/8099408c8eecd2d8d806f4e87b12d693e3f4549d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x11.h calls getpid() without including <unistd.h>, which used to be
pulled in transitively by libstdc++ headers.

Hydra build: https://hydra.nixos.org/build/352537094

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sh/shadershark/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
index 80888fac95c3..6cc22cba5fba 100644
--- a/pkgs/by-name/sh/shadershark/package.nix
+++ b/pkgs/by-name/sh/shadershark/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AYZWfqMckPKgXNIX9kAAv1mvD3opLi5EUElFsigiF3c=";
   };
 
+  postPatch = ''
+    substituteInPlace x11.h \
+      --replace-fail "#include <cstring>" "#include <cstring>
+    #include <unistd.h>"
+  '';
+
   nativeBuildInputs = [
     pkg-config
     makeWrapper
