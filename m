From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {docs,pkgs}: add required ids for documentation nodes
Date: Sun, 04 Oct 2026 12:02:37 +0000
Message-ID: <570128.rc4177454145@nixpkgs.nixlore.dev>
In-Reply-To: <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
References: <570128@nixpkgs.nixlore.dev> <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570128#discussion_r4177454145
X-GitHub-Login: l0b0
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

Are ID segments supposed to be allowed to start with a digit? Not saying they shouldn't, it's just a common pattern to only allow alpha characters at the start.
