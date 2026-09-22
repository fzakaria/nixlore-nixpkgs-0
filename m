From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Tue, 22 Sep 2026 16:07:53 +0000
Message-ID: <564727.rc4073764264@nixpkgs.nixlore.dev>
In-Reply-To: <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev> <564727.patch.ed429d3b904c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727#discussion_r4073764264
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/update.py b/pkgs/by-name/fa/factorio/update.py
> @@ -33,11 +33,33 @@
> [...]
> +class Version:
> +    version: str
> +    @property
> +    def ver(self):
> +        return [int(v) for v in self.version.split(".")]
> +    def __eq__(self, other):
> +        return self.ver == other.ver
> +    def __ne__(self, other):

Can you try defining only __eq__ and __lt__ and use functools.total_ordering for the rest? I don't know if it stacks properly with dataclass, but it's definitely going to be less verbose if it works.
