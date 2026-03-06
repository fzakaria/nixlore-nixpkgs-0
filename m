From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono_repo: init at 6.6.3
Date: Fri, 06 Mar 2026 05:25:32 +0000
Message-ID: <491085.rc2893901245@nixpkgs.nixlore.dev>
In-Reply-To: <491085.rc2893214650@nixpkgs.nixlore.dev>
References: <491085@nixpkgs.nixlore.dev> <491085.rc2893214650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491085#discussion_r2893901245
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mono_repo/update.nix b/pkgs/by-name/mo/mono_repo/update.nix
> @@ -0,0 +1,61 @@
> [...]
> +    common-updater-scripts
> +    nix-update
> +    yq-go
> +    dart
> +    nix
> +  ];
> +  text = ''
> +    pname="''${UPDATE_NIX_PNAME:-${packageName}}"

Why do that? I have separated all the hardcoded strings in the let in block so that they can be easily found and so that it's clear to a developer. Given that I maintain multiple packages, if something breaks, I want to be able to fix all of them quickly and not fix one by one, or copy paste something and forget to fix the hardcoded strings etc. My original way was more practical to me and it was accepted in reviews where it was discussed at length like here: https://github.com/NixOS/nixpkgs/pull/491086

I'd like to keep the update script consistent with the other one. It's much easier for me to maintain when they are all the same.
