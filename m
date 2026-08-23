From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ntlk: fix build in Darwin sandbox
Date: Sun, 23 Aug 2026 23:00:51 +0000
Message-ID: <555884.patch.2416f047c23c@nixpkgs.nixlore.dev>
In-Reply-To: <555884@nixpkgs.nixlore.dev>
References: <555884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555884/commits/2416f047c23c3fd2b411e548a9ef58c225fd01df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21190bf6144beb2b8a4b4655de98358026ff4025)
---
 pkgs/development/python-modules/nltk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index 9958388f1e3d..6b2ada0190e3 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -113,6 +113,8 @@ buildPythonPackage (finalAttrs: {
     dataDir = pkgs.callPackage ./data-dir.nix { };
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Natural Language Processing ToolKit";
     mainProgram = "nltk";
