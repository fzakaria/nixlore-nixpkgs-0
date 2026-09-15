From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Tue, 15 Sep 2026 01:34:15 +0000
Message-ID: <543078.rc4011119185@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4009908516@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4009908516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4011119185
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

I haven't made it far enough in this PR yet to read the code that actually sets/reads this `relay` value, but I've seen mentions of nsenter and socat in code I have not read yet.

Is it possible to avoid the tunneling and instead do something with a socket that we share through a bind mount with the container?
