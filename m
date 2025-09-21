From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: Re-add possibility for overrides
Date: Sun, 21 Sep 2025 15:04:34 +0000
Message-ID: <444989.patch.0629431073bf@nixpkgs.nixlore.dev>
In-Reply-To: <444989@nixpkgs.nixlore.dev>
References: <444989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444989/commits/0629431073bfa0c36c78e7a2f21f7d6d77156c37
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interface for the overrides `withRdpClient` and `extPatches` was
removed with #411095.

(cherry picked from commit ec923b65ee39a1a7d599a903edab305784a5925b)
---
 pkgs/by-name/te/teleport_16/package.nix | 3 +++
 pkgs/by-name/te/teleport_17/package.nix | 3 +++
 pkgs/by-name/te/teleport_18/package.nix | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/te/teleport_16/package.nix b/pkgs/by-name/te/teleport_16/package.nix
index c8e14a52137b..0bfbaf2a497c 100644
--- a/pkgs/by-name/te/teleport_16/package.nix
+++ b/pkgs/by-name/te/teleport_16/package.nix
@@ -2,6 +2,8 @@
   buildTeleport,
   buildGo124Module,
   wasm-bindgen-cli_0_2_95,
+  withRdpClient ? true,
+  extPatches ? [ ],
 }:
 buildTeleport rec {
   version = "16.5.15";
@@ -12,4 +14,5 @@ buildTeleport rec {
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_95;
   buildGoModule = buildGo124Module;
+  inherit withRdpClient extPatches;
 }
diff --git a/pkgs/by-name/te/teleport_17/package.nix b/pkgs/by-name/te/teleport_17/package.nix
index 35bd56a07432..660a9437e7f7 100644
--- a/pkgs/by-name/te/teleport_17/package.nix
+++ b/pkgs/by-name/te/teleport_17/package.nix
@@ -2,6 +2,8 @@
   buildTeleport,
   buildGo124Module,
   wasm-bindgen-cli_0_2_95,
+  withRdpClient ? true,
+  extPatches ? [ ],
 }:
 
 buildTeleport rec {
@@ -13,4 +15,5 @@ buildTeleport rec {
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_95;
   buildGoModule = buildGo124Module;
+  inherit withRdpClient extPatches;
 }
diff --git a/pkgs/by-name/te/teleport_18/package.nix b/pkgs/by-name/te/teleport_18/package.nix
index f0c459886425..96081e9578d7 100644
--- a/pkgs/by-name/te/teleport_18/package.nix
+++ b/pkgs/by-name/te/teleport_18/package.nix
@@ -2,6 +2,8 @@
   buildTeleport,
   buildGo124Module,
   wasm-bindgen-cli_0_2_99,
+  withRdpClient ? true,
+  extPatches ? [ ],
 }:
 
 buildTeleport rec {
@@ -13,4 +15,5 @@ buildTeleport rec {
 
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_99;
   buildGoModule = buildGo124Module;
+  inherit withRdpClient extPatches;
 }
