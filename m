From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/85] ollama: patch to not install openclaw daemon
Date: Sun, 24 May 2026 16:41:22 +0000
Message-ID: <523674.patch.8aa5d7818da5@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/8aa5d7818da564e5a319f7b341f35f58043c1eb2
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index ad2af1ccce96..57e54fbe44ea 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -148,6 +148,10 @@ goBuild (finalAttrs: {
     ./interactive-launch-fix.patch
   ];
 
+  patches = [
+    ./ollama-no-openclaw-daemon.patch
+  ];
+
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
