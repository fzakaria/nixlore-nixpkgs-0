From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nailgun: drop
Date: Fri, 04 Sep 2026 08:06:25 +0000
Message-ID: <559791.patch.6328591c5664@nixpkgs.nixlore.dev>
In-Reply-To: <559791@nixpkgs.nixlore.dev>
References: <559791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559791/commits/6328591c5664942ceeab96e9b41aeb897e852988
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declared it unmaintained: https://github.com/facebookarchive/nailgun
---
 pkgs/by-name/na/nailgun/package.nix | 80 -----------------------------
 1 file changed, 80 deletions(-)
 delete mode 100644 pkgs/by-name/na/nailgun/package.nix

diff --git a/pkgs/by-name/na/nailgun/package.nix b/pkgs/by-name/na/nailgun/package.nix
deleted file mode 100644
index ec5917aeae3d..000000000000
--- a/pkgs/by-name/na/nailgun/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  stdenvNoCC,
-  fetchMavenArtifact,
-  fetchFromGitHub,
-  jre,
-  makeWrapper,
-  symlinkJoin,
-}:
-
-let
-  version = "1.0.0";
-  nailgun-server = fetchMavenArtifact {
-    groupId = "com.facebook";
-    artifactId = "nailgun-server";
-    inherit version;
-    sha256 = "1mk8pv0g2xg9m0gsb96plbh6mc24xrlyrmnqac5mlbl4637l4q95";
-  };
-
-  commonMeta = {
-    license = lib.licenses.asl20;
-    homepage = "https://www.martiansoftware.com/nailgun/";
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-
-  server = stdenvNoCC.mkDerivation {
-    pname = "nailgun-server";
-    inherit version;
-
-    nativeBuildInputs = [ makeWrapper ];
-
-    dontUnpack = true;
-    installPhase = ''
-      runHook preInstall
-
-      makeWrapper ${jre}/bin/java $out/bin/ng-server \
-        --add-flags '-classpath ${nailgun-server.jar}:$CLASSPATH com.facebook.nailgun.NGServer'
-
-      runHook postInstall
-    '';
-
-    meta = commonMeta // {
-      description = "Server for running Java programs from the command line without incurring the JVM startup overhead";
-      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    };
-  };
-
-  client = stdenv.mkDerivation {
-    pname = "nailgun-client";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "facebook";
-      repo = "nailgun";
-      rev = "nailgun-all-v${version}";
-      sha256 = "1syyk4ss5vq1zf0ma00svn56lal53ffpikgqgzngzbwyksnfdlh6";
-    };
-
-    makeFlags = [ "PREFIX=$(out)" ];
-
-    meta = commonMeta // {
-      description = "Client for running Java programs from the command line without incurring the JVM startup overhead";
-    };
-  };
-in
-symlinkJoin rec {
-  pname = "nailgun";
-  inherit client server version;
-
-  paths = [
-    client
-    server
-  ];
-
-  meta = commonMeta // {
-    description = "Client, protocol, and server for running Java programs from the command line without incurring the JVM startup overhead";
-  };
-}
