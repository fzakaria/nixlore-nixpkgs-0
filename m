From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beam.interpreters.erlang_27: 27.3.4.12 -> 27.3.4.13
Date: Wed, 10 Jun 2026 22:18:09 +0000
Message-ID: <530528.patch.5fa69fa3657e@nixpkgs.nixlore.dev>
In-Reply-To: <530528@nixpkgs.nixlore.dev>
References: <530528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530528/commits/5fa69fa3657e9dfcaa8c667401b30656236a0ecc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.13
(cherry picked from commit 7e3443724004c3d96c6b2d95acb5b16d3304fc5f)
---
 pkgs/development/interpreters/erlang/27.nix            |  4 ++--
 .../interpreters/erlang/generic-builder.nix            | 10 ----------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index 52b3e41cee8a..0cd3bf547172 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.12";
-  hash = "sha256-RnCBGuqEEJ+3kkbiVNLSb8sAh2i9SNyH9ixkqtAbjsk=";
+  version = "27.3.4.13";
+  hash = "sha256-2WF+EWq1S9IaDuUuG8IR09LjYvEq81E88oq6yFazkkM=";
 }
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 24f145e288e4..646bf961f038 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -21,7 +21,6 @@
   parallelBuild ? true,
 
   fetchFromGitHub,
-  fetchpatch2,
   gawk,
   gnum4,
   gnused,
@@ -112,15 +111,6 @@ stdenv.mkDerivation {
   ++ optionals javacSupport [ openjdk11 ]
   ++ optionals enableSystemd [ systemd ];
 
-  patches = lib.optionals (!wxSupport && major == "27") [
-    # https://github.com/erlang/otp/pull/11162
-    (fetchpatch2 {
-      name = "otp-27-doc-target-fix.patch";
-      url = "https://github.com/erlang/otp/commit/7ce587b61a2557fca79f1c130794abf834f37ee1.patch?full_index=1";
-      hash = "sha256-Ce6tWUzeF6TQMxus7ultxG2piFllw/xa5IPLCxSd024=";
-    })
-  ];
-
   # disksup requires a shell
   postPatch = ''
     substituteInPlace lib/os_mon/src/disksup.erl --replace-fail '"sh ' '"${runtimeShell} '
