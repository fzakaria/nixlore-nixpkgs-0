From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir_1_19: 1.19.0-rc.0 -> 1.19.0-rc.1
Date: Sun, 05 Oct 2025 12:39:58 +0000
Message-ID: <448836.patch.65d2c0d8f5e8@nixpkgs.nixlore.dev>
In-Reply-To: <448836@nixpkgs.nixlore.dev>
References: <448836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448836/commits/65d2c0d8f5e8d55902d84d1dbfb635171cb96f8a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elixir-lang/elixir/releases/tag/v1.19.0-rc.1
---
 pkgs/development/interpreters/elixir/1.19.nix          |  6 +++---
 .../interpreters/elixir/generic-builder.nix            | 10 ++++++----
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.19.nix b/pkgs/development/interpreters/elixir/1.19.nix
index 91e229662fe9..a8d9a73b0499 100644
--- a/pkgs/development/interpreters/elixir/1.19.nix
+++ b/pkgs/development/interpreters/elixir/1.19.nix
@@ -1,8 +1,8 @@
 { mkDerivation }:
 mkDerivation {
-  version = "1.19.0-rc.0";
-  sha256 = "sha256-9Upk3DLxFVetK3fChLr0UjRi2WnvSndVvBW0RfM5hTk=";
-  # https://hexdocs.pm/elixir/1.19.0-rc.0/compatibility-and-deprecations.html#table-of-deprecations
+  version = "1.19.0-rc.1";
+  sha256 = "sha256-GqnIVktRWT7f73a1EolFbKi70fz0ncuyqh3gl/17Zh0=";
+  # https://hexdocs.pm/elixir/1.19.0-rc.1/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
   minimumOTPVersion = "26";
   escriptPath = "lib/elixir/scripts/generate_app.escript";
 }
diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 09a1eb96ea84..82a53c2509e8 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -137,9 +137,11 @@ else
     };
 
     pos = builtins.unsafeGetAttrPos "sha256" args;
-    meta = with lib; {
+
+    meta = {
       homepage = "https://elixir-lang.org/";
       description = "Functional, meta-programming aware language built on top of the Erlang VM";
+      changelog = "https://github.com/elixir-lang/elixir/releases/tag/v${version}";
 
       longDescription = ''
         Elixir is a functional, meta-programming aware language built on
@@ -149,8 +151,8 @@ else
         with hot code upgrades.
       '';
 
-      license = licenses.asl20;
-      platforms = platforms.unix;
-      teams = [ teams.beam ];
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.unix;
+      teams = [ lib.teams.beam ];
     };
   }
