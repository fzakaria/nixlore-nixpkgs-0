From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixf, nixt, nixd: build with nixVersions.latest
Date: Sat, 19 Sep 2026 19:43:29 +0000
Message-ID: <565023.patch.bcb65fc7dbe2@nixpkgs.nixlore.dev>
In-Reply-To: <565023@nixpkgs.nixlore.dev>
References: <565023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565023/commits/bcb65fc7dbe2a1feb38ce38b8bbde0182bd4b070
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the latest Nix instead of pinning nixComponents_2_34; nixd 2.9.3
builds and passes the nixf/nixt test suites against Nix 2.35.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/tools/language-servers/nixd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 9cfaa5008550..b5cbd6524392 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  nixComponents = nixVersions.nixComponents_2_34;
+  nixComponents = nixVersions.latest.libs;
   common = rec {
     version = "2.9.3";
 
