From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncdown: init at 0.2.0
Date: Tue, 21 Apr 2026 22:17:55 +0000
Message-ID: <512211.patch.54471c3f03c4@nixpkgs.nixlore.dev>
In-Reply-To: <512211@nixpkgs.nixlore.dev>
References: <512211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512211/commits/54471c3f03c4453d9a70003e4652876782f9917d
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds syncdown cli tool via bun build compile
---
 pkgs/by-name/sy/syncdown/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sy/syncdown/package.nix

diff --git a/pkgs/by-name/sy/syncdown/package.nix b/pkgs/by-name/sy/syncdown/package.nix
new file mode 100644
index 000000000000..53a833460ae1
--- /dev/null
+++ b/pkgs/by-name/sy/syncdown/package.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, bun, cacert, fetchFromGitHub, writeShellScriptBin
+, autoPatchelfHook, }:
+let
+  pname = "syncdown";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hjinco";
+    repo = "syncdown";
+    rev = "cf7ef40af6c8a5f7b46a1798d3b367d6ddb1a108";
+    hash = "sha256-J9OccGQeWPxs/OC4iDvr9yyZC2WrTofW9SZ5XDb4MIU=";
+  };
+
+  srcWithDeps = stdenv.mkDerivation {
+    name = "syncdown-src-with-deps";
+    inherit src;
+    nativeBuildInputs = [ bun cacert ];
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-JuDE6Df6cue3hQz9aAXr7nq377eNIzb9z2S9RldrR0I=";
+    buildPhase = ''
+      export HOME=$(mktemp -d)
+      bun install --frozen-lockfile --ignore-scripts
+    '';
+    installPhase = "cp -r . $out";
+  };
+in writeShellScriptBin "syncdown" ''
+  exec ${bun}/bin/bun run ${srcWithDeps}/apps/cli/src/bin.ts "$@"
+''
