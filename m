From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Sat, 07 Nov 2026 11:51:30 +0000
Message-ID: <582741.rc4501580750@nixpkgs.nixlore.dev>
In-Reply-To: <582741.patch.19778ac43cfc@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.patch.19778ac43cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4501580750
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix

`localstack-ext` is removed without an alias

nixpkgs convention is to add something like `localstack-ext = throw "'localstack-ext' has been removed as it was discontinued upstream"; # Added 2026-11-xx.` in `pkgs/top-level/python-aliases.nix`.
 Without it, users get a bare "attribute missing" error.

I'd also put the removal in its own commit (`python3Packages.localstack-ext: drop`) instead of the localstack bump commit.
