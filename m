From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serverless: drop
Date: Sat, 22 Nov 2025 20:57:49 +0000
Message-ID: <464100.patch.b21c3ab5b385@nixpkgs.nixlore.dev>
In-Reply-To: <464100@nixpkgs.nixlore.dev>
References: <464100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464100/commits/b21c3ab5b38576c534e39dd7d860b825d57f1ace
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.x of Serverless is no longer maintained by Serverless, and
has various security vulnerabilities.

Version 4.x is maintained upstream, but it is now closed-source.
We cannot simply switch the license to "unfree" because, although there
is a way to download the current release binary from Serverless,
it is no longer suitable for packaging in Nixpkgs.

Specifically:
* The only way to download a binary is unversioned, so builds of old
  versions would either fail, happen to work if it is cached, or would
  silently build the new version.
* Automatic updates are enabled, and the updates go to your home
  directory (and the updated binary either does nothing or silently
  replaces the packaged version in your PATH).

These could be worked around if it were possible to build from source,
but it isn't: see serverless/serverless#12761.

In light of all of this, I think this package should be removed.
---
 pkgs/by-name/se/serverless/package-lock.json | 15639 -----------------
 pkgs/by-name/se/serverless/package.nix       |    34 -
 pkgs/top-level/aliases.nix                   |     1 +
 3 files changed, 1 insertion(+), 15673 deletions(-)
 delete mode 100644 pkgs/by-name/se/serverless/package-lock.json
 delete mode 100644 pkgs/by-name/se/serverless/package.nix

[nixlore: this patch is 589191 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/se/serverless/package-lock.json b/pkgs/by-name/se/serverless/package-lock.json
diff --git a/pkgs/by-name/se/serverless/package.nix b/pkgs/by-name/se/serverless/package.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b21c3ab5b38576c534e39dd7d860b825d57f1ace.patch
