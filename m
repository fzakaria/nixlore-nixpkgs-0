From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir_1_14: remove as EOL
Date: Wed, 08 Oct 2025 12:32:36 +0000
Message-ID: <449902.patch.7642dcb112b7@nixpkgs.nixlore.dev>
In-Reply-To: <449902@nixpkgs.nixlore.dev>
References: <449902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449902/commits/7642dcb112b7d1446121f9458d84db9abbc99a2b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     | 5 -----
 pkgs/development/interpreters/elixir/1.14.nix | 9 ---------
 pkgs/top-level/all-packages.nix               | 1 -
 pkgs/top-level/beam-packages.nix              | 1 -
 4 files changed, 16 deletions(-)
 delete mode 100644 pkgs/development/interpreters/elixir/1.14.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 2c6dd9cc15dc..5f1d2311fa7f 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -76,11 +76,6 @@ let
         debugInfo = true;
       };
 
-      elixir_1_14 = lib'.callElixir ../interpreters/elixir/1.14.nix {
-        inherit erlang;
-        debugInfo = true;
-      };
-
       # Remove old versions of elixir, when the supports fades out:
       # https://hexdocs.pm/elixir/compatibility-and-deprecations.html
 
diff --git a/pkgs/development/interpreters/elixir/1.14.nix b/pkgs/development/interpreters/elixir/1.14.nix
deleted file mode 100644
index 173941779e40..000000000000
--- a/pkgs/development/interpreters/elixir/1.14.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation {
-  version = "1.14.5";
-  sha256 = "sha256-bCCTjFT+FG1hz+0H6k/izbCmi0JgO3Kkqc3LWWCs5Po=";
-  # https://hexdocs.pm/elixir/1.14.5/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
-  minimumOTPVersion = "23";
-  maximumOTPVersion = "26";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 798adf664c28..380f75159c8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5746,7 +5746,6 @@ with pkgs;
   inherit (beam.packages.erlang_26.beamPackages)
     elixir_1_16
     elixir_1_15
-    elixir_1_14
     ;
 
   inherit (beam.packages.erlang)
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 79dc9d8077cb..36f5f86edfdf 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -56,7 +56,6 @@ in
       elixir_1_17
       elixir_1_16
       elixir_1_15
-      elixir_1_14
       elixir-ls
       lfe
       lfe_2_1
