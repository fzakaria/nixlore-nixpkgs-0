From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vim/kakoune updaters: preserve src.tag metadata
Date: Thu, 16 Apr 2026 02:42:14 +0000
Message-ID: <510468.patch.fe52f190b941@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468/commits/fe52f190b94195b1c04729f62bd158251d54a26d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep fetcher tag metadata when reading current plugin state from Nix.

The updater needs to know whether a plugin was fetched by tag or by commit.
Without carrying src.tag through, tagged sources are read back as if rev were
always the canonical source identifier, which breaks tag-aware comparisons and
cache behavior later in the update flow.
---
 pkgs/applications/editors/kakoune/plugins/update.py         | 1 +
 pkgs/applications/editors/vim/plugins/utils/get-plugins.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/kakoune/plugins/update.py b/pkgs/applications/editors/kakoune/plugins/update.py
index 169304c9aa4e..1aea9baa2906 100755
--- a/pkgs/applications/editors/kakoune/plugins/update.py
+++ b/pkgs/applications/editors/kakoune/plugins/update.py
@@ -40,6 +40,7 @@ let
           submodules = value.src.fetchSubmodules or false;
           sha256 = value.src.outputHash;
           rev = value.src.rev;
+          tag = value.src.tag or null;
         }}
       else
         null;
diff --git a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
index 4c874e98cda4..3b8e346bb5f0 100644
--- a/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/get-plugins.nix
@@ -23,6 +23,7 @@ let
           submodules = value.src.fetchSubmodules or false;
           sha256 = value.src.outputHash;
           inherit (value.src) rev;
+          tag = value.src.tag or null;
         }
       else
         null;
