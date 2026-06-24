From: "gitmpr" <89863774+gitmpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim-remote: fix --version by replacing pkg_resources with importlib.metadata
Date: Wed, 24 Jun 2026 20:56:28 +0000
Message-ID: <535073.patch.1dc6a05f19df@nixpkgs.nixlore.dev>
In-Reply-To: <535073@nixpkgs.nixlore.dev>
References: <535073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535073/commits/1dc6a05f19df6fdddc5e8515c91e8c943044a90b
X-GitHub-Login: gitmpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-remote/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ne/neovim-remote/package.nix b/pkgs/by-name/ne/neovim-remote/package.nix
index b59e027d1c6c..da9599188336 100644
--- a/pkgs/by-name/ne/neovim-remote/package.nix
+++ b/pkgs/by-name/ne/neovim-remote/package.nix
@@ -25,6 +25,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       url = "https://github.com/mhinz/neovim-remote/commit/56d2a4097f4b639a16902390d9bdd8d1350f948c.patch";
       hash = "sha256-/PjE+9yfHtOUEp3xBaobzRM8Eo2wqOhnF1Es7SIdxvM=";
     })
+    # Fix nvr --version: replace deprecated pkg_resources with importlib.metadata
+    # (stdlib since Python 3.8). setuptools was correctly kept in build-system
+    # only; this avoids adding it as a spurious runtime dependency.
+    ./use-importlib-metadata.patch
   ];
 
   build-system = with python3.pkgs; [ setuptools ];
