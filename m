From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/85] ollama: remove duplicate patches attribute
Date: Sun, 24 May 2026 16:41:24 +0000
Message-ID: <523674.patch.1a3355150143@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/1a3355150143796754a6866549c26bae9be33f93
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A second `patches = [./ollama-no-openclaw-daemon.patch];` block was
introduced at the same scope as the existing one, causing
"attribute 'patches' already defined" eval errors. The patch is
already included in the canonical patches list.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/ol/ollama/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 354643fa4f81..fad8c5bd36a1 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -148,10 +148,6 @@ goBuild (finalAttrs: {
     ./interactive-launch-fix.patch
   ];
 
-  patches = [
-    ./ollama-no-openclaw-daemon.patch
-  ];
-
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
