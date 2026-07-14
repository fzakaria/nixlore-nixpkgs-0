From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] rocqPackages.mkRocqDerivation: fix the build of equation by re-introducing COQPATH
Date: Tue, 14 Jul 2026 13:28:46 +0000
Message-ID: <541797.patch.3bc15ebf22d7@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/3bc15ebf22d74a091c3c0647b90518d41496e517
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dune (in Coq lang mode) requires COQPATH, contrary to other tools such
as coq_makefile.

I used an AI for the last step: getting the suggestion of using
`preBuild` instead of `env`.

Assisted-by: Copilot:Claude Haiku 4.5
---
 pkgs/build-support/rocq/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rocq/default.nix b/pkgs/build-support/rocq/default.nix
index 6a25a171cb25..996acbed09e7 100644
--- a/pkgs/build-support/rocq/default.nix
+++ b/pkgs/build-support/rocq/default.nix
@@ -213,6 +213,12 @@ stdenv.mkDerivation (
         }
         // (args.env or { });
 
+      preBuild =
+        optionalString (useCoq && useDune && lib.versionAtLeast rocq-core.rocq-version "9.0") ''
+          export COQPATH="$ROCQPATH"
+        ''
+        + (args.preBuild or "");
+
       meta =
         (
           {
