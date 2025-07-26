From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: swtich from erlang 27 to erlang 28 minimal
Date: Sat, 26 Jul 2025 19:12:56 +0000
Message-ID: <428666.patch.2f05cc0e4bf7@nixpkgs.nixlore.dev>
In-Reply-To: <428666@nixpkgs.nixlore.dev>
References: <428666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428666/commits/2f05cc0e4bf7781d2ae28e00c43ba13c3776ae06
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livebook/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/livebook/package.nix b/pkgs/by-name/li/livebook/package.nix
index 317f2bf5ccf5..64dc8150c8d9 100644
--- a/pkgs/by-name/li/livebook/package.nix
+++ b/pkgs/by-name/li/livebook/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  beamPackages,
+  beamMinimal28Packages,
   makeWrapper,
-  rebar3,
-  elixir,
-  erlang,
   fetchFromGitHub,
   nixosTests,
   nix-update-script,
 }:
+let
+  beamPackages = beamMinimal28Packages;
+in
 beamPackages.mixRelease rec {
   pname = "livebook";
   version = "0.16.4";
 
-  inherit elixir;
+  inherit (beamPackages) elixir;
 
-  buildInputs = [ erlang ];
+  buildInputs = [ beamPackages.erlang ];
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -36,11 +36,11 @@ beamPackages.mixRelease rec {
     wrapProgram $out/bin/livebook \
       --prefix PATH : ${
         lib.makeBinPath [
-          elixir
-          erlang
+          beamPackages.elixir
+          beamPackages.erlang
         ]
       } \
-      --set MIX_REBAR3 ${rebar3}/bin/rebar3
+      --set MIX_REBAR3 ${beamPackages.rebar3}/bin/rebar3
   '';
 
   passthru = {
