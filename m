From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] coursier: pass the packaged jre to child processes
Date: Fri, 14 Aug 2026 21:06:37 +0000
Message-ID: <552784.patch.3747e0844422@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784/commits/3747e0844422099dda4131c786069604c58cd3a7
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It put the jre on PATH but left JAVA_HOME alone, so anything consulting
that rather than PATH got nothing - and `cs java` will go and fetch a jdk
of its own when JAVA_HOME is unset.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/co/coursier/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coursier/package.nix b/pkgs/by-name/co/coursier/package.nix
index 8630f61ca429..a796fca59b6f 100644
--- a/pkgs/by-name/co/coursier/package.nix
+++ b/pkgs/by-name/co/coursier/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     patchShebangs $out/bin/cs
     wrapProgram $out/bin/cs \
       --prefix PATH ":" ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${jre.home} \
       --prefix LD_LIBRARY_PATH ":" ${libPath}
 
     runHook postInstall
