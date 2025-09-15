From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 15 Sep 2025 08:02:30 +0000
Message-ID: <440684.rc2348175894@nixpkgs.nixlore.dev>
In-Reply-To: <440684.rc2347176539@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.rc2347176539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2348175894
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"
> +  ];
> +
> +  env = {
> +    CGO_ENABLED = "1";
> +  };

Looking at upstream there seem to only be a few tests (see [ostui_test.go](https://git.sr.ht/~ser/ostui/tree/main/item/ostui_test.go),  [api_test.go](https://git.sr.ht/~ser/ostui/tree/main/item/subsonic/api_test.go)) adding `checkFlags = [ "-skip=Test…" ];` for the various tests still failed the check on darwin with an exception. Hence my proposal to skip all checks on darwin. Please verify my claim in case I missed something :)
