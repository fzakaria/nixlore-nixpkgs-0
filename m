From: "Marco Prevedello" <32065059+Preve92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: correct example syntax nix repl
Date: Tue, 24 Mar 2026 11:38:10 +0000
Message-ID: <503012.patch.8ca15249dc12@nixpkgs.nixlore.dev>
In-Reply-To: <503012@nixpkgs.nixlore.dev>
References: <503012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503012/commits/8ca15249dc12c2e40a4aa4715d8cb7b3773cead1
X-GitHub-Login: Preve92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the example code for introspection of the current configuration
using `nix repl` the given code does not work.  According to the
documentation in `nix repl --help`, the correct expression is `nix
repl --expr 'import <nixpkgs/nixos> {}'.
---
 nixos/doc/manual/configuration/modularity.section.md | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/modularity.section.md b/nixos/doc/manual/configuration/modularity.section.md
index ee495bb4bc60..027a5ebe235b 100644
--- a/nixos/doc/manual/configuration/modularity.section.md
+++ b/nixos/doc/manual/configuration/modularity.section.md
@@ -113,7 +113,7 @@ Interactive exploration of the configuration is possible using `nix
   repl`, a read-eval-print loop for Nix expressions. A typical use:
 
 ```ShellSession
-$ nix repl '<nixpkgs/nixos>'
+$ nix repl --expr 'import <nixpkgs/nixos> {}'
 
 nix-repl> config.networking.hostName
 "mandark"
@@ -122,6 +122,10 @@ nix-repl> map (x: x.hostName) config.services.httpd.virtualHosts
 [ "example.org" "example.gov" ]
 ```
 
+Note that this default to the configuration file paths stored in
+`NIX_PATH`. You may pass a different path as
+`'import <nixpkgs/nixos> { configuration = /path/to/configuration.nix; }'`
+
 While abstracting your configuration, you may find it useful to generate
 modules using code, instead of writing files. The example below would
 have the same effect as importing a file which sets those options.
