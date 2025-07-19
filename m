From: "@norpol" <2230917+norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquibase: disable analytics by default
Date: Sat, 19 Jul 2025 21:54:43 +0000
Message-ID: <426771.patch.1db3660e6e69@nixpkgs.nixlore.dev>
In-Reply-To: <426771@nixpkgs.nixlore.dev>
References: <426771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426771/commits/1db3660e6e69586b75da25920d08d08eab5d8264
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquibase/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 548e85df8d72..aa01bb695842 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       # there’s a lot of escaping, but I’m not sure how to improve that
       cat > $out/bin/liquibase <<EOF
       #!/usr/bin/env bash
+      export LIQUIBASE_ANALYTICS_ENABLED="\''${LIQUIBASE_ANALYTICS_ENABLED:-false}"
       # taken from the executable script in the source
       CP=""
       ${addJars "$out/internal/lib"}
