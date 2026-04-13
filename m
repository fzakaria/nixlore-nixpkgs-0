From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Add option to disable serial output
Date: Mon, 13 Apr 2026 09:47:22 +0000
Message-ID: <509496.rc3072141555@nixpkgs.nixlore.dev>
In-Reply-To: <509496.patch.5d1137baf906@nixpkgs.nixlore.dev>
References: <509496@nixpkgs.nixlore.dev> <509496.patch.5d1137baf906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509496#discussion_r3072141555
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -169,6 +183,17 @@ def main() -> None:
> [...]
> +            "info": LogLevel.INFO,
> +            "warning": LogLevel.WARNING,
> +            "error": LogLevel.ERROR,
> +        }
> +        logger.set_log_level(log_level_map[args.log_level])
> +
> +    if args.no_serial_output and args.no_serial_output.lower() in ("1", "true", "yes"):
> +        logger.mute()

i suggest to use the already existing serial log muting instead of general muting
