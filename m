From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 13:50:23 +0000
Message-ID: <587981.rc4615012176@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615012176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135023.qyz-QrB7nXtUMlHml5HwbSaMjEOgnt6v-mxpMrM_Ftk@z>

> diff --git a/nixos/tests/playit.nix b/nixos/tests/playit.nix
> @@ -0,0 +1,53 @@
> [...]
> +    start_all()
> +
> +    with subtest("service starts and reads its credential"):
> +        machine.wait_for_unit("playit.service")
> +
> +    with subtest("runtime and state directories"):
> +        machine.succeed("test \"$(stat -c %a /run/playit)\" = 755")
> +        machine.succeed("test \"$(stat -L -c %a /var/lib/playit)\" = 700")

```suggestion
```
that just tests systemd
