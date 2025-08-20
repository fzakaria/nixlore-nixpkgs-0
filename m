From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Wed, 20 Aug 2025 13:50:51 +0000
Message-ID: <432529.rc2288242099@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2267102929@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2267102929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2288242099
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -47,6 +47,10 @@
>    ./config/xdg/sounds.nix
>    ./config/xdg/terminal-exec.nix
>    ./config/zram.nix
> +  ./contracts/default.nix

Normally `config` is available, but NixOS also uses split evaluation for docs, making that... complicated.
Maybe some `meta.buildInSandbox = false` can help?

https://github.com/NixOS/nixpkgs/blob/160ee19abbe6ba229d5315a51099f5a8362a1879/nixos/modules/misc/meta.nix#L69-L82
