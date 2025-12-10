From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: 1.10.8 -> 1.11.1
Date: Wed, 10 Dec 2025 17:22:53 +0000
Message-ID: <469428.rc2607556438@nixpkgs.nixlore.dev>
In-Reply-To: <469428.rc2604638540@nixpkgs.nixlore.dev>
References: <469428@nixpkgs.nixlore.dev> <469428.rc2604638540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469428#discussion_r2607556438
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -15,27 +16,25 @@
> [...]
>        "-X"
>        "github.com/opentofu/opentofu/version.dev=no"
>      ];
>  
> -    postConfigure = ''
> -      # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
> -      substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
> -        --replace-fail "/bin/stty" "${coreutils}/bin/stty"

Replacing it with wrapper is a more robust solution longterm. Could be done in another PR though if wanted.

Although in my opinion who cares where does stty come from, unless it solves any real problem, I would not wrap that at all, makes it simpler.
