From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {docs,pkgs}: add required ids for documentation nodes
Date: Wed, 07 Oct 2026 09:18:48 +0000
Message-ID: <570128.rc4205169638@nixpkgs.nixlore.dev>
In-Reply-To: <570128.rc4177454145@nixpkgs.nixlore.dev>
References: <570128@nixpkgs.nixlore.dev> <570128.rc4177454145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570128#discussion_r4205169638
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -617,24 +617,26 @@ def included_options(self, token: Token, tokens: Sequence[Token], i: int) -> str
>  def _to_base26(n: int) -> str:
>      return (_to_base26(n // 26) if n > 26 else "") + chr(ord("A") + n % 26)
>  
> +# lowercase words joined by dashes
> +_ID_SEGMENT = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")

Updated the regex. No leading numbers, no tailing dashes allowed, also added some more tests for that.

-> See: https://regex101.com/r/3huqxp/2
