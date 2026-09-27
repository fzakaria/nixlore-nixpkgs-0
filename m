From: "AI-George AI-Shammas" <ai-georgyo@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] ocamlPackages.melange: keep a single output
Date: Sun, 27 Sep 2026 07:22:44 +0000
Message-ID: <567354.patch.287515003318@nixpkgs.nixlore.dev>
In-Reply-To: <567354@nixpkgs.nixlore.dev>
References: <567354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567354/commits/287515003318028a49268a6bf0b4a1c10de1b3dd
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

melc needs melange's standard library at runtime, so the library can't
be split into a separate dev output without creating a reference cycle.

Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/tools/ocaml/melange/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index 72bfbb821953..cfca870b320a 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -60,6 +60,11 @@ buildDunePackage {
   inherit pname;
   inherit version;
   minimalOCamlVersion = "4.14";
+
+  # melc needs melange's standard library at runtime,
+  # so the library can't be split into a separate "dev" output.
+  outputs = [ "out" ];
+
   src = fetchurl {
     url = "https://github.com/melange-re/${pname}/releases/download/${version}/${pname}-${version}.tbz";
     inherit hash;
