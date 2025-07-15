From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] storj-uplink: fix tests on sandboxed darwin
Date: Tue, 15 Jul 2025 05:14:06 +0000
Message-ID: <425295.patch.3ee063159e21@nixpkgs.nixlore.dev>
In-Reply-To: <425295@nixpkgs.nixlore.dev>
References: <425295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425295/commits/3ee063159e2125176be995c89018ca44831f6f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/st/storj-uplink/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/storj-uplink/package.nix b/pkgs/by-name/st/storj-uplink/package.nix
index 117eafe8c164..136418cc650b 100644
--- a/pkgs/by-name/st/storj-uplink/package.nix
+++ b/pkgs/by-name/st/storj-uplink/package.nix
@@ -24,6 +24,9 @@ buildGoModule rec {
     "-w"
   ];
 
+  # Tests fail with 'listen tcp 127.0.0.1:0: bind: operation not permitted'.
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Command-line tool for Storj";
     homepage = "https://storj.io";
