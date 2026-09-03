From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] rosec-bitwarden-pm: mark as broken
Date: Thu, 03 Sep 2026 10:54:56 +0000
Message-ID: <559492.patch.877df62e0208@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492/commits/877df62e020869a15fd36519781651bdd1696c5e
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rosecd can not load providers from the nix store currently, so the package
cannot be used; waiting on upstream changes.
---
 pkgs/by-name/ro/rosec-bitwarden-pm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
index 6a70da1aef62..919352a798c5 100644
--- a/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
+++ b/pkgs/by-name/ro/rosec-bitwarden-pm/package.nix
@@ -27,5 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mikilio ];
     platforms = lib.platforms.wasi;
+    # rosecd can not load providers from the nix store currently; waiting
+    # on upstream changes.
+    broken = true;
   };
 })
