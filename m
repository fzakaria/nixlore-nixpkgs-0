From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 10 Aug 2026 08:47:49 +0000
Message-ID: <443747.rc3747958601@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3741655534@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3741655534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3747958601
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  installTargets = [
> +    "install"
> +  ]
> +  ++ lib.optionals systemdSupport [
> +    "install-systemd"
> +  ];

Peeking at the code, it seems that it will try to override its initial default value using [both `HOSTNAME` and `gethostname(2)`](https://github.com/gophernicus/gophernicus/blob/0dc47480f140d2b72e751f64bdffea554b58adb9/src/gophernicus.c#L420-L423) before [subsequently being overridden by whatever is passed using `-h` at runtime](https://github.com/gophernicus/gophernicus/blob/0dc47480f140d2b72e751f64bdffea554b58adb9/src/gophernicus.c#L521-L525).

Instead of wrapping the binary, I'll try to get rid of all `-h` flags from systemd, xinetd and launchd-related files. I think those would have overridden the `HOSTNAME` value even with the wrapping.
