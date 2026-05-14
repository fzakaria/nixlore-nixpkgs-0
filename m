From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: linux: enable 3-stage bootstrap for final-stage GCC
Date: Thu, 14 May 2026 00:41:08 +0000
Message-ID: <519966.patch.5c049b6b6dc6@nixpkgs.nixlore.dev>
In-Reply-To: <519966@nixpkgs.nixlore.dev>
References: <519966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519966/commits/5c049b6b6dc6a4a22d7f29778a8d91b7453b1996
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage 3 GCC is the compiler used to emit all final stdenv tooling
(libgcc, libstdc++, the final cc-wrapper'd gcc itself). Without an
internal 3-stage bootstrap it inherits libgcc/libstdc++ from xgcc,
which is itself emitted by bootstrap-tools/minimal-bootstrap GCC.

Flipping disableBootstrap=false here makes the final compiler
self-emitted, so every binary in the final stdenv links a libgcc
produced by the same GCC that compiled it. Costs ~3x the stage 3 GCC
build time, but it's a one-time cost on the bootstrap critical path.
---
 pkgs/stdenv/linux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index d8c9470e5dfa..99f26df1c598 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -587,6 +587,8 @@ in
               commonGccOverrides
               // {
                 inherit (prevStage) which;
+                # Self-emit libgcc/libstdc++; otherwise the final stdenv links xgcc-emitted ones.
+                disableBootstrap = false;
               }
             )).overrideAttrs
               (a: {
