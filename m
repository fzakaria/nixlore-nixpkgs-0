From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-chrome: system-wide module
Date: Sun, 19 Apr 2026 10:15:03 +0000
Message-ID: <493396.rc3106666716@nixpkgs.nixlore.dev>
In-Reply-To: <493396.rc2842902367@nixpkgs.nixlore.dev>
References: <493396@nixpkgs.nixlore.dev> <493396.rc2842902367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493396#discussion_r3106666716
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/google-chrome.nix b/nixos/modules/programs/google-chrome.nix
> @@ -0,0 +1,62 @@
> [...]
> +      example = "--disable-gpu --enable-features=VaapiVideoDecoder";
> +      description = ''
> +        Extra command line arguments passed to Google Chrome.
> +      '';
> +    };
> +
> +    policies = lib.mkOption {
> +      type = lib.types.attrs;

As flexible as attrs can be in Nix. Instead of hardcoding all policies this is a simpler and better way to handle it. Policies are converted to JSON in the `config` block in the final file.
