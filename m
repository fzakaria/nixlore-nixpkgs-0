From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librechat: mark vulnerable
Date: Mon, 27 Apr 2026 10:23:25 +0000
Message-ID: <513974.patch.84cda4461c4b@nixpkgs.nixlore.dev>
In-Reply-To: <513974@nixpkgs.nixlore.dev>
References: <513974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513974/commits/84cda4461c4b12026a9e81d4936b23a30c283c24
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport librechat updates because they depend on npmDepsFetcherVersion 2 to build.
Version 0.8.0 is affected by two known CVEs that have been fixed by updates we currently can't backport.
Three other CVEs have only been introduced in version 0.8.2/0.8.3 (and fixed after), they do not affect this version.

Not-cherry-picked-because: only 25.11 is affected
---
 pkgs/by-name/li/librechat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
index 1bdedae56441..c55870c3c441 100644
--- a/pkgs/by-name/li/librechat/package.nix
+++ b/pkgs/by-name/li/librechat/package.nix
@@ -92,5 +92,9 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ niklaskorz ];
     mainProgram = "librechat-server";
+    knownVulnerabilities = [
+      "CVE-2026-34371"
+      "CVE-2026-31949"
+    ];
   };
 }
