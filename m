From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] pkgs/top-level/metrics.nix: turn off aliases in the evaluation
Date: Fri, 12 Sep 2025 21:11:09 +0000
Message-ID: <442477.patch.8ac12754cecb@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/8ac12754cecbfffadeb97178a32584f9342df04b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mirrors `ci/eval` and also prevents many warnings from being logged.
---
 pkgs/top-level/metrics.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 26ef31c4a1d8..fe9437572e93 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -201,4 +201,11 @@ stdenvNoCC.mkDerivation {
     exit_status = "%x";
     command = "%C";
   };
+
+  # Don't allow aliases anywhere in Nixpkgs for the metrics.
+  env.NIXPKGS_CONFIG = builtins.toFile "nixpkgs-config.nix" ''
+    {
+      allowAliases = false;
+    }
+  '';
 }
