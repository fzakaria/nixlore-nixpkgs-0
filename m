From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 21:50:40 +0000
Message-ID: <597441.rc4806399834@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e4a7457d347e@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e4a7457d347e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4806399834
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
> @@ -112,7 +112,12 @@ in
> [...]
>            ]
> -          assert len(lego_run_commands) == 2, lego_run_commands
> +
> +          # There's a comment that contains `lego run`, remove it here.
> +          assert len(lego_run_commands) == 3, lego_run_commands
> +          assert lego_run_commands[0].startswith("# when")
> +
> +          del lego_run_commands[0]

Skipping comments instead would be more explicit and simpler?
```python
if not line.lstrip().startswith("#") and "lego run " in line
```
