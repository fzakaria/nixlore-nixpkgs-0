From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elixir_1_15, elixir_1_16: remove
Date: Wed, 01 Apr 2026 21:36:07 +0000
Message-ID: <505827.patch.00b34cfd1534@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827/commits/00b34cfd1534f5e0d19d58a13a7f764854d34c52
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are only supported on OTP 26, which has been removed
---
 pkgs/development/beam-modules/default.nix     | 10 ----------
 pkgs/development/interpreters/elixir/1.15.nix |  7 -------
 pkgs/development/interpreters/elixir/1.16.nix |  7 -------
 pkgs/top-level/aliases.nix                    |  2 ++
 pkgs/top-level/beam-packages.nix              |  6 ++++--
 5 files changed, 6 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/interpreters/elixir/1.15.nix
 delete mode 100644 pkgs/development/interpreters/elixir/1.16.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 7a309226187d..4f21710b070d 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -71,16 +71,6 @@ let
         debugInfo = true;
       };
 
-      elixir_1_16 = callPackage ../interpreters/elixir/1.16.nix {
-        inherit erlang;
-        debugInfo = true;
-      };
-
-      elixir_1_15 = callPackage ../interpreters/elixir/1.15.nix {
-        inherit erlang;
-        debugInfo = true;
-      };
-
       # Remove old versions of elixir, when the supports fades out:
       # https://hexdocs.pm/elixir/compatibility-and-deprecations.html
 
diff --git a/pkgs/development/interpreters/elixir/1.15.nix b/pkgs/development/interpreters/elixir/1.15.nix
deleted file mode 100644
index ca38b3b9a2a4..000000000000
--- a/pkgs/development/interpreters/elixir/1.15.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-import ./generic-builder.nix {
-  version = "1.15.7";
-  hash = "sha256-6GfZycylh+sHIuiQk/GQr1pRQRY1uBycSQdsVJ0J13k=";
-  # https://hexdocs.pm/elixir/1.15.0/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
-  minimumOTPVersion = "24";
-  maximumOTPVersion = "26";
-}
diff --git a/pkgs/development/interpreters/elixir/1.16.nix b/pkgs/development/interpreters/elixir/1.16.nix
deleted file mode 100644
index 5845ff8bbb52..000000000000
--- a/pkgs/development/interpreters/elixir/1.16.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-import ./generic-builder.nix {
-  version = "1.16.3";
-  hash = "sha256-WUBqoz3aQvBlSG3pTxGBpWySY7I0NUcDajQBgq5xYTU=";
-  # https://hexdocs.pm/elixir/1.16.0/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
-  minimumOTPVersion = "24";
-  maximumOTPVersion = "26";
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1718036142fd..8919a4008683 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -642,6 +642,8 @@ mapAliases {
   electron_37 = throw "electron_37 has been removed in favor of newer versions"; # Added 2026-03-20
   electron_37-bin = throw "electron_37-bin has been removed in favor of newer versions"; # Added 2026-03-20
   elementsd-simplicity = throw "'elementsd-simplicity' has been removed due to lack of maintenance, consider using 'elementsd' instead"; # Added 2025-06-04
+  elixir_1_15 = throw "'elixir_1_15' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
+  elixir_1_16 = throw "'elixir_1_16' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
   elixir_ls = throw "'elixir_ls' has been renamed to/replaced by 'elixir-ls'"; # Converted to throw 2025-10-27
   elm-github-install = throw "'elm-github-install' has been removed as it is abandoned upstream and only supports Elm 0.18.0"; # Added 2025-08-25
   emacsMacport = throw "'emacsMacport' has been renamed to/replaced by 'emacs-macport'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 694963d069d0..d97d3d0c8718 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -56,11 +56,10 @@ in
       elixir_1_19
       elixir_1_18
       elixir_1_17
-      elixir_1_16
-      elixir_1_15
       elixir-ls
       lfe
       ;
+
   };
 
   # Helper function to generate package set with a specific Erlang version.
@@ -80,4 +79,7 @@ in
 }
 // lib.optionalAttrs config.allowAliases {
   erlang_26 = throw "'erlang_26' has been removed, as it is EOL"; # added 2026-04-01
+
+  elixir_1_16 = throw "'elixir_1_16' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
+  elixir_1_15 = throw "'elixir_1_15' has been removed, due to the removal of erlang_26 as EOL"; # added 2026-04-01
 }
