From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] dnote: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:23 +0000
Message-ID: <592823.patch.2abd37ed65c8@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/2abd37ed65c890bf950ae7409084e3813f93e5f4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/dn/dnote/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
index 92c9682bbb5d..c35100616422 100644
--- a/pkgs/by-name/dn/dnote/package.nix
+++ b/pkgs/by-name/dn/dnote/package.nix
@@ -10,6 +10,7 @@
   versionCheckHook,
   postgresqlTestHook,
   postgresql,
+  sqlite,
   defaultApiEndPoint ? "https://api.getdnote.com",
 }:
 
@@ -65,6 +66,8 @@ buildGoModule rec {
     nodejs
   ];
 
+  buildInputs = [ sqlite ];
+
   nativeCheckInputs = [
     postgresqlTestHook
     postgresql
