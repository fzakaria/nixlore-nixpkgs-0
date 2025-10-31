From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libpq: mark as insecure
Date: Fri, 31 Oct 2025 09:52:11 +0000
Message-ID: <457197.patch.fba03169bd0a@nixpkgs.nixlore.dev>
In-Reply-To: <457197@nixpkgs.nixlore.dev>
References: <457197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457197/commits/fba03169bd0a778c60db41522ef585c44bda257d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/libpq.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index d3f3da989186..e702a9096c09 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -163,5 +163,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C application programmer's interface to PostgreSQL";
     changelog = "https://www.postgresql.org/docs/release/${finalAttrs.version}/";
     pkgConfigModules = [ "libpq" ];
+    knownVulnerabilities = [ "CVE-1234-5678" ];
   };
 })
