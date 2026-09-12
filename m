From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlfmt: make sure script interpreter is patched
Date: Sat, 12 Sep 2026 13:44:04 +0000
Message-ID: <562596.patch.bbfa2752a235@nixpkgs.nixlore.dev>
In-Reply-To: <562596@nixpkgs.nixlore.dev>
References: <562596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562596/commits/bbfa2752a23541448ef3ec922f93c43cdc8d7a97
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise impure #!/usr/bin/env escript remains
---
 pkgs/development/beam-modules/erlfmt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
index 4e848c51e551..1a6581cc4d70 100644
--- a/pkgs/development/beam-modules/erlfmt/default.nix
+++ b/pkgs/development/beam-modules/erlfmt/default.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   rebar3Relx,
+  erlang,
 }:
 
 rebar3Relx rec {
@@ -16,6 +17,8 @@ rebar3Relx rec {
     tag = "v${version}";
   };
 
+  buildInputs = [ erlang ];
+
   meta = {
     homepage = "https://github.com/WhatsApp/erlfmt";
     description = "Automated code formatter for Erlang";
