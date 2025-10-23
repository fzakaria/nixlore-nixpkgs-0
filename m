From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-lts: fix check failure
Date: Thu, 23 Oct 2025 15:45:30 +0000
Message-ID: <454941.rc2455693964@nixpkgs.nixlore.dev>
In-Reply-To: <454941.r3370676645@nixpkgs.nixlore.dev>
References: <454941@nixpkgs.nixlore.dev> <454941.r3370676645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454941#discussion_r2455693964
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
> @@ -8,4 +8,8 @@ import ./generic.nix {
>      "--override-filename"
>      "pkgs/by-name/fo/forgejo/lts.nix"
>    ];
> +  patches = [
> +    # fix ipv6 url in tests, remove > 11.0.6
> +    ./0d9a8e3fa2cf9228290ed1a9a5767e6ba204edd7.patch
> +  ];

Personally I would move this into `generic.nix`, as we already use a version conditional there, and it's less noisy when having to undo this again with the upcoming 11.0.7.

But I can see how this argument can go in both directions. Not blocking.
