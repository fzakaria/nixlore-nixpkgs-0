From: "Luke Bailey" <baileylu@tcd.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mixRelease: Default to allowing local networking on darwin
Date: Sat, 29 Nov 2025 04:10:53 +0000
Message-ID: <466154.patch.85215b5f478b@nixpkgs.nixlore.dev>
In-Reply-To: <466154@nixpkgs.nixlore.dev>
References: <466154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466154/commits/85215b5f478b33d41945e7437fe29ce8e76a9dfc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c277543b39d1a04891da20da10f3a1bc6edb640f)
---
 pkgs/development/beam-modules/mix-release.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 05d2aa81bae9..feda1738dbef 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -129,6 +129,8 @@ stdenv.mkDerivation (
     MIX_DEBUG = if enableDebugInfo then 1 else 0;
     HEX_OFFLINE = 1;
 
+    __darwinAllowLocalNetworking = true;
+
     DEBUG = if enableDebugInfo then 1 else 0; # for Rebar3 compilation
     # The API with `mix local.rebar rebar path` makes a copy of the binary
     # some older dependencies still use rebar.
