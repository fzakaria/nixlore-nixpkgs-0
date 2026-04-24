From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Fri, 24 Apr 2026 22:31:08 +0000
Message-ID: <471064.c4316791135@nixpkgs.nixlore.dev>
In-Reply-To: <471064@nixpkgs.nixlore.dev>
References: <471064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471064#issuecomment-4316791135
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is due to https://github.com/NixOS/nixpkgs/pull/505334, my PR https://github.com/NixOS/nixpkgs/pull/513052 fixes this.

As a workaround for the moment, when you add rstudio in your config, you can override it like so:
```nix
pkgs.rstudio.override {
	nodejs-slim = pkgs.nodejs // {
		python = pkgs.nodejs-slim.python;
	};
}
```
