From: "alex p" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] doc/readme: shorten local development section
Date: Mon, 28 Sep 2026 09:27:04 +0000
Message-ID: <567803.patch.b9aa61b45347@nixpkgs.nixlore.dev>
In-Reply-To: <567803@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803/commits/b9aa61b45347f8209c5752ac1be70f472714f1b8
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 37 ++++++++++++-------------------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index d93873598b70..1374e7bf66db 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -33,51 +33,38 @@ nix-repl> :doc lib.mapAttrsToList
 
 See [Document structure](#document-structure) for a structural template.
 
-The rendering tool is [nixos-render-docs](../pkgs/by-name/ni/nixos-render-docs), sometimes abbreviated `nrd`.
+## Building and navigating documentation locally
 
-## Contributing to this documentation
+The Nixpkgs manual is rendered by [nixos-render-docs](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`)
 
-You can quickly check your edits with `nix-build`:
-
-```ShellSession
-$ cd /path/to/nixpkgs
-$ nix-build doc
-```
-
-If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
+Its index is [`nav.json`](https://github.com/NixOS/nixpkgs/blob/master/doc/nav.json).
 
 ### Development environment
 
-To reduce repetition, consider using tools from the documentation development environment:
+Consider using the tooling in the documentation development environment.
 
 ```ShellSession
 $ cd /path/to/nixpkgs/doc
 $ nix-shell
 ```
 
-To load the documentation development environment automatically when entering that directory:
+### Live preview
 
-1. Install [`nix-direnv`](https://search.nixos.org/packages?channel=unstable&query=nix-direnv#show=nix-direnv)
-1. Set up direnv in the documentation directory:
+Within the developer environment, run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.
 
-   ```ShellSession
-   $ cd doc
-   $ echo "use nix" > .envrc
-   $ direnv allow
-   ```
+Changes to the renderer `pkgs/by-name/ni/nixos-render-docs` need a manual restart: run `devmode` again.
 
-#### Live preview
+### Building the docs
 
-Run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual: it rebuilds on every change and reloads the page in your browser automatically.
+To build the documentation, run `nix-build doc`.
 
-Changes to the renderer 'pkgs/by-name/ni/nixos-render-docs' need a manual restart. Run: `devmode` again.
+A successful build is stored in `./result/share/doc/nixpkgs/manual.html`.
 
 ### Testing redirects
 
-Once you have a successful build, you can open the relevant HTML (path mentioned above) in a browser along with the anchor, and observe the redirection.
+Once you have a successful build, you can open the aforementioned path in a browser along with the anchor, and observe the redirection.
 
-Note that if you already loaded the page and *then* input the anchor, you will need to perform a reload.
-This is because browsers do not re-run client JS code when only the anchor has changed.
+To test redirects, perform a browser refresh, as browsers do not re-run client JS code when only the anchor has changed.
 
 ## Syntax
 
