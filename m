From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Mon, 14 Sep 2026 21:48:00 +0000
Message-ID: <543078.rc4009908516@nixpkgs.nixlore.dev>
In-Reply-To: <543078.r5202888519@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.r5202888519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4009908516
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/config.py b/nixos/lib/test-driver/src/test_driver/config.py
> @@ -5,16 +5,36 @@
> [...]
> +
> +DisplayViewerConfiguration = VncDisplayViewerConfiguration
> +
> +
> +class NspawnX11VncExporterConfiguration(BaseModel):
> +    kind: Literal["x11-vnc"]
> +    server: Path
> +    relay: Path

I'm not sure what `server` and `relay` are. This might make sense when I read more of this PR, but the commit that introduced it ("nixos/test-driver: model display exporters and viewers") doesn't make sense by itself.
