From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-ui-server: fix darwin build
Date: Tue, 20 Oct 2026 11:31:22 +0000
Message-ID: <576360.patch.0b8f5b7ebba9@nixpkgs.nixlore.dev>
In-Reply-To: <576360@nixpkgs.nixlore.dev>
References: <576360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576360/commits/0b8f5b7ebba9f9e366e1a16bbab140bab11cddcf
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index b6cdd7115394..220fae4318ce 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -27,6 +27,8 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
