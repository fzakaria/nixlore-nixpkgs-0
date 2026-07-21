From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvlens: 0.13.0 -> 0.15.1
Date: Tue, 21 Jul 2026 20:21:24 +0000
Message-ID: <497879.rc3625444703@nixpkgs.nixlore.dev>
In-Reply-To: <497879.patch.eddbbd5ec8db@nixpkgs.nixlore.dev>
References: <497879@nixpkgs.nixlore.dev> <497879.patch.eddbbd5ec8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497879#discussion_r3625444703
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
> @@ -6,23 +6,30 @@
> [...]
> -    hash = "sha256-8NEZH+a1HBQ7lVcJlIEaeDjFU8c+4Zm6JOe0IiK0nIU=";
> +    hash = "sha256-nXrgQRjQkAnSP/knIG4oemwle4U0SvaefMIfBfRDcc8=";
>    };
>  
> -  cargoHash = "sha256-ro+vlkuX2eZ6Sh8uW/0ZZJnl8YqW7Yij+6xneQMDpEQ=";
> +  # skips app::tests::test_copy_selection_crlf
> +  # needed due https://github.com/YS-L/csvlens/issues/158
> +  CI = "true";

```suggestion
  env.CI = "true";
```
Intended to be exported as a environment variable.
