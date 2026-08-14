From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] bloop: give the wrapper a jre
Date: Fri, 14 Aug 2026 21:06:02 +0000
Message-ID: <552782.patch.de49e1fc4af9@nixpkgs.nixlore.dev>
In-Reply-To: <552782@nixpkgs.nixlore.dev>
References: <552782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552782/commits/de49e1fc4af985fe7f5b31ac97e1d06b5a81b401
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper referenced no jre at all: propagatedBuildInputs put one in the
closure but on nobody PATH, so the client found a java only if the user
happened to have one, and overriding jre changed nothing at run time.

Now that the wrapper carries it, the propagation is redundant and was
pushing the jre into the build environment of every dependent. Dropping
it does mean bloop no longer puts a java on the PATH of anything that
takes it as an input, `nix-shell -p bloop` included; add a jre alongside
it if you relied on that.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/bl/bloop/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bloop/package.nix b/pkgs/by-name/bl/bloop/package.nix
index 4e7fb08d0a51..856540513ade 100644
--- a/pkgs/by-name/bl/bloop/package.nix
+++ b/pkgs/by-name/bl/bloop/package.nix
@@ -52,14 +52,17 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     zlib
   ];
-  propagatedBuildInputs = [ jre ];
 
   installPhase = ''
     runHook preInstall
 
     install -D -m 0755 ${bloop-binary} $out/.bloop-wrapped
 
-    makeWrapper $out/.bloop-wrapped $out/bin/bloop
+    # The client starts a jvm build server, so it needs a jre on PATH and in
+    # JAVA_HOME; propagating the jre put it in the closure but on nobody's PATH.
+    makeWrapper $out/.bloop-wrapped $out/bin/bloop \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${jre.home}
 
     #Install completions
     installShellCompletion --name bloop --bash ${bloop-bash}
