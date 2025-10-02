From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] erlang: switch to pname and src tag
Date: Thu, 02 Oct 2025 16:50:27 +0000
Message-ID: <448033.patch.94ad9783cfec@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033/commits/94ad9783cfecb82463d70fa20acda74ff3040df7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/generic-builder.nix         | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 0b0d991554f0..45574267e7a4 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -31,9 +31,9 @@
   baseName ? "erlang",
   version,
   sha256 ? null,
-  rev ? "OTP-${version}",
+  tag ? "OTP-${version}",
   src ? fetchFromGitHub {
-    inherit rev sha256;
+    inherit tag sha256;
     owner = "erlang";
     repo = "otp";
   },
@@ -79,14 +79,7 @@ let
   major = builtins.head (builtins.splitVersion version);
 in
 stdenv.mkDerivation {
-  # name is used instead of pname to
-  # - not have to pass pnames as argument
-  # - have a separate pname for erlang (main module)
-  name =
-    "${baseName}"
-    + optionalString javacSupport "_javac"
-    + optionalString odbcSupport "_odbc"
-    + "-${version}";
+  pname = "${baseName}" + optionalString javacSupport "_javac" + optionalString odbcSupport "_odbc";
 
   inherit src version;
 
