From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! WIP: meta.problems: migrate unsupported platform warnings
Date: Fri, 24 Jul 2026 13:02:20 +0000
Message-ID: <545234.patch.7808463e2d20@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234/commits/7808463e2d204e6ba82ebd76178d5122c64fe6a5
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enabled the meta.problems `unsupported` error variant.
---
 pkgs/top-level/config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 058e383e0b7a..62fa95da5481 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -549,6 +549,11 @@ in
         kind = "removal";
         handler = "warn";
       }
+      # unsupported platforms should abort eval
+      {
+        kind = "unsupported";
+        handler = "error";
+      }
       (lib.mkIf (lib.elem "maintainerless" config.showDerivationWarnings) {
         kind = "maintainerless";
         handler = "warn";
