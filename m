From: "Kaleb Elwert" <belak@coded.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gotools: add update script
Date: Mon, 19 Oct 2026 21:13:57 +0000
Message-ID: <576125.patch.6b2bb1f7652e@nixpkgs.nixlore.dev>
In-Reply-To: <576125@nixpkgs.nixlore.dev>
References: <576125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576125/commits/6b2bb1f7652ea599270789eb4aec3f93d5088170
X-GitHub-Login: belak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index cce11d7f736d..70a6b9930d64 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   go,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -43,6 +44,8 @@ buildGoModule (finalAttrs: {
       --suffix PATH : ${lib.makeBinPath [ go ]}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Additional tools for Go development";
     longDescription = ''
