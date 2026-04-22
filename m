From: "UndyingSoul" <UndyingSoul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wingedit: init at 3.3.2
Date: Wed, 22 Apr 2026 02:52:22 +0000
Message-ID: <512238.rc3121317951@nixpkgs.nixlore.dev>
In-Reply-To: <512238.patch.a486d30a7a0f@nixpkgs.nixlore.dev>
References: <512238@nixpkgs.nixlore.dev> <512238.patch.a486d30a7a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512238#discussion_r3121317951
X-GitHub-Login: UndyingSoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midas/wingedit.nix b/pkgs/applications/audio/midas/wingedit.nix
> @@ -0,0 +1,21 @@
> [...]
> +    url =
> +      let
> +        lower = lib.strings.toLower type;
> +        cap =
> +          (lib.strings.toUpper (builtins.substring 0 1 lower))
> +          + (builtins.substring 1 (builtins.stringLength lower - 1) lower);
> +      in
> +        "https://cdn-media.empowertribe.com/54ca5aa1529e442b977a9b77bc81c458/${cap}-Edit_LINUX_${version}.tar.gz";

The tar.gz name is `Wing-Edit_LINUX_3.3.2.tar.gz`, but the binary inside is `WING-Edit`, so there's a bit of CAPS Conversion i.e. WING -> Wing

As an alternative, I thought about simplifying this, and not using the `${type}` variable like x32edit/m32edit is using, and just statically defining it as `Wing-Edit_LINUX_${version}.tar.gz`
