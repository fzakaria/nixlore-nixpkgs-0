From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bequiet-udev-rules: init at 0-unstable-2026-02-19; nixos/hardware: init bequiet (udev rules for bequiet peripherals [mice and keyboards])
Date: Mon, 28 Sep 2026 13:14:42 +0000
Message-ID: <492195.rc4122555321@nixpkgs.nixlore.dev>
In-Reply-To: <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
References: <492195@nixpkgs.nixlore.dev> <492195.patch.7f6242e2412c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195#discussion_r4122555321
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bequiet-udev-rules/package.nix b/pkgs/by-name/be/bequiet-udev-rules/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    udevCheckHook
> +  ];
> +
> +  # Source: https://iocenter.bequiet.com/update-udev.sh
> +  src = [ ./bequiet.rules ];

I'd like to replace the local file with a fetch using `fetchurl` that we then parse/process/run as necessary to get the output. That makes the source provenance much clearer.
