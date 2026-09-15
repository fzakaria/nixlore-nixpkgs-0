From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printer-driver-xprinter: init at 3.13.55
Date: Tue, 15 Sep 2026 07:16:57 +0000
Message-ID: <563458.rc4012991877@nixpkgs.nixlore.dev>
In-Reply-To: <563458.patch.36afe7c6eb56@nixpkgs.nixlore.dev>
References: <563458@nixpkgs.nixlore.dev> <563458.patch.36afe7c6eb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563458#discussion_r4012991877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printer-driver-xprinter/package.nix b/pkgs/by-name/pr/printer-driver-xprinter/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      echo "No Xprinter filters found for architecture ${driverArch}" >&2
> +      exit 1
> +    fi
> +
> +    for filter in "''${filters[@]}"; do
> +      name="$(basename "$filter" "-${driverArch}")"
> +
> +      install -Dm755 \

```suggestion
      install -D \
```

775 is the default.
