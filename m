From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Sat, 12 Sep 2026 04:52:44 +0000
Message-ID: <539076.rc3995158834@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3993834856@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3993834856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3995158834
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix

Agreed. I removed the IDN backport and the downstream IPv6 patch rather than carrying
 them in nixpkgs. I do not plan to upstream the IPv6 normalization as part of this change.
 I also removed the identifier deduplication and related normalization tests. The NixOS
 26.11 migration note now tells users to use unique, canonical identifiers with IDNA
 A-labels and RFC 5952 notation for IPv6 addresses. The account migration lock and its
 regression test remain. All six ACME VM tests pass locally.
