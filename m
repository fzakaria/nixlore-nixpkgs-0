From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 04:55:38 +0000
Message-ID: <543078.rc4226739478@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4009908516@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4009908516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4226739478
X-GitHub-Login: booxter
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

The new version switches back to TigerVNC that can do a socket file. (For some reason, I no longer experience artifact issues I did with it before, so it's actually possible. Lucky me!)
