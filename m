From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitMinimal: fix mismerge
Date: Wed, 14 Oct 2026 10:33:32 +0000
Message-ID: <573962.patch.a88102b6eed8@nixpkgs.nixlore.dev>
In-Reply-To: <573962@nixpkgs.nixlore.dev>
References: <573962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573962/commits/a88102b6eed8181fa77634e6c75fc49f220f0606
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2c87a32948d2 (Merge remote-tracking branch origin/staging-next into
staging, 2026-10-07) seems to have accidentally backed out the change
from 6e9e4313d59b (gitMinimal: enable rust support, 2026-09-27) /
#567405.
---
 pkgs/by-name/gi/gitMinimal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index 52143117c967..ae4929e944f2 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -12,7 +12,6 @@ git.override (
     osxkeychainSupport = false;
     pythonSupport = false;
     perlSupport = false;
-    rustSupport = false; # Needed for bootstrap
     withpcre2 = false;
     cargo = cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
