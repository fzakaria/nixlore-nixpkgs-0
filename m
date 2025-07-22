From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: Add warning when Rust JSON format is used
Date: Tue, 22 Jul 2025 17:49:33 +0000
Message-ID: <427521.patch.7959d0085016@nixpkgs.nixlore.dev>
In-Reply-To: <427521@nixpkgs.nixlore.dev>
References: <427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427521/commits/7959d0085016e0a5728af96ee0c58b16fdd3bac2
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This format is unstable and may change without warning
between releases. It is not part of the Rust
backwards-compat guarentee.
---
 lib/systems/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 6f5be39d29ac..119e7a25dd22 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -505,7 +505,9 @@ let
             rustcTargetSpec =
               rust.rustcTargetSpec or (
                 if rust ? platform then
-                  builtins.toFile (final.rust.rustcTarget + ".json") (toJSON rust.platform)
+                  lib.warnOnInstantiate
+                    "The Rust target JSON format is unstable, and may change between releases without warning."
+                    (builtins.toFile (final.rust.rustcTarget + ".json") (toJSON (rust.platform)))
                 else
                   final.rust.rustcTarget
               );
