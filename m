From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 2.1.12 -> 2.1.20, add arm64
Date: Tue, 22 Sep 2026 16:35:24 +0000
Message-ID: <564727.rc4074012888@nixpkgs.nixlore.dev>
In-Reply-To: <564727.rc4073764264@nixpkgs.nixlore.dev>
References: <564727@nixpkgs.nixlore.dev> <564727.rc4073764264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564727#discussion_r4074012888
X-GitHub-Login: KaiSforza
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

Done. It does work with both of them.
