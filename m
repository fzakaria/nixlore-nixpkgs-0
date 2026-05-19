From: "epicrazzmatazz" <epicrazzmatazz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/suricata: add support for NFQUEUE packet capture mode
Date: Tue, 19 May 2026 21:16:35 +0000
Message-ID: <519957.rc3269682986@nixpkgs.nixlore.dev>
In-Reply-To: <519957.rc3269404461@nixpkgs.nixlore.dev>
References: <519957@nixpkgs.nixlore.dev> <519957.rc3269404461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519957#discussion_r3269682986
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -167,19 +190,43 @@ in
> [...]
> +          true
> +        else
> +          let
> +            first = lists.head l;
> +            # using tail recursively is slow
> +            second = lists.head (lists.tail l);
> +          in
> +          second == first + 1 && listIsSequential (lists.tail l);

Thank you for optimizing this; I am new to functional programming.
