From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] postgresqlPackages.smlar: disable updateScript, no tags upstream
Date: Tue, 10 Nov 2026 03:33:52 +0000
Message-ID: <585891.patch.de52a845dfb8@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/de52a845dfb8bf7438d2b3fae7662c4422012423
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/servers/sql/postgresql/ext/smlar.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/smlar.nix b/pkgs/servers/sql/postgresql/ext/smlar.nix
index a76353fa10df..17c33f66f2b4 100644
--- a/pkgs/servers/sql/postgresql/ext/smlar.nix
+++ b/pkgs/servers/sql/postgresql/ext/smlar.nix
@@ -17,6 +17,9 @@ postgresqlBuildExtension {
 
   makeFlags = [ "USE_PGXS=1" ];
 
+  # Upstream has no tags and only a git:// URL, and the version is a bare date
+  passthru.updateScript = null;
+
   meta = {
     description = "Compute similarity of any one-dimensional arrays";
     homepage = "http://sigaev.ru/git/gitweb.cgi?p=smlar.git";
