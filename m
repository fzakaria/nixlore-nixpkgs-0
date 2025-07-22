From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elixir_1_{14,15,16}: fix build with erlang 26
Date: Tue, 22 Jul 2025 06:26:40 +0000
Message-ID: <427362.patch.c44eecc2c3e8@nixpkgs.nixlore.dev>
In-Reply-To: <427362@nixpkgs.nixlore.dev>
References: <427362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427362/commits/c44eecc2c3e8fd8aa6053b14e49b3dcd1714e123
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those throw an error right now and break CI.

(cherry picked from commit c75ae07474065cb55bbbc61eb8d0d8b1d1e3fb54)
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66297b7165e6..517ae947e7e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6412,10 +6412,13 @@ with pkgs;
     elixir
     elixir_1_18
     elixir_1_17
+    elixir-ls
+    ;
+
+  inherit (beam.packages.erlang_26.beamPackages)
     elixir_1_16
     elixir_1_15
     elixir_1_14
-    elixir-ls
     ;
 
   inherit (beam.packages.erlang)
