From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] maintainers/scripts/coverage.nix: add sri hash check
Date: Wed, 10 Jun 2026 00:56:15 +0000
Message-ID: <530162.patch.de6f35e4160c@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/de6f35e4160cfe6227ca5cc840251e1f77cd9cb2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index 4c80df26be5b..a5d00d036e5c 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -224,6 +224,8 @@ let
       version = lib.getVersion package;
       strictDeps = package.strictDeps;
       __structuredAttrs = package.__structuredAttrs;
+      # https://github.com/NixOS/nixpkgs/issues/325892
+      srihash = !(lib.hasInfix ":" package.src.hash);
       # ${ if ? then } syntax over // optionalAttrs for perf benefits
       # see https://github.com/NixOS/nixpkgs/pull/506793
       # premature optimization can be fun :)
