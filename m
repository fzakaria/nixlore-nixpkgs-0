From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] sbt: require Java 17 or newer
Date: Fri, 14 Aug 2026 21:11:54 +0000
Message-ID: <552788.patch.5862b54947f1@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/5862b54947f11fc1836c6bf09162c74564efbe22
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postPatch bakes -java-home into conf/sbtopts, so the jre this derivation
is given is the one every sbt invocation runs on, and sbt 2 exits with
"sbt 2.x requires JDK 17 or above" on anything older. Asserting turns that
into an evaluation error, as scala-cli already does.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index e9b7a17ebf31..b81a28a2f4a4 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -17,9 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YM54pQtya1szKlJ342PWfAKPFqOhUVf3ikFsCylJvG0=";
   };
 
-  postPatch = ''
-    echo -java-home ${jre.home} >>conf/sbtopts
-  '';
+  # This is baked into conf/sbtopts below, so it is the JDK every sbt
+  # invocation runs on, and sbt 2 refuses to start on anything older.
+  postPatch =
+    assert lib.assertMsg (lib.versionAtLeast jre.version "17.0.0") ''
+      sbt requires Java 17 or newer, but ${jre.name} is ${jre.version}
+    '';
+    ''
+      echo -java-home ${jre.home} >>conf/sbtopts
+    '';
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
