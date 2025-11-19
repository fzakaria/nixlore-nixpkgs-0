From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Wed, 19 Nov 2025 18:21:24 +0000
Message-ID: <454660.rc2543106224@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2542999063@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2542999063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2543106224
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

I've been thinking about whether it makes sense to make this module loadable: looks like chipsec tries to do it [on its own](https://github.com/chipsec/chipsec/blob/main/chipsec/helper/linux/linuxhelper.py#L166-L167) by looking for the module in its own [directory](https://github.com/chipsec/chipsec/blob/main/chipsec/helper/linux/linuxhelper.py#L131).

It feels a little dishonest to to make it loadable because chipsec seems to try to unload it/reload it anyway, but at the same time I don't see any harm in allowing the module to be loaded manually.
