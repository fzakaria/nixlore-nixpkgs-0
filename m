From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Tue, 13 Jan 2026 06:06:56 +0000
Message-ID: <479022.rc2684964637@nixpkgs.nixlore.dev>
In-Reply-To: <479022.rc2683966569@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.rc2683966569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2684964637
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -117,6 +123,10 @@ in
>        requires = lib.optional cfg.database.createLocally "postgresql.target";
>        after = lib.optional cfg.database.createLocally "postgresql.target";
>        environment = lib.filterAttrs (_: v: v != null) cfg.settings;
> +      preStart = ''
> +        "${pkgs.coreutils}/bin/rm" -rf /var/lib/homebox/tmp

They aren't needed as long as `${pkgs.coreutils}` contains no space. I use quotes to say I don't want word splitting to happen. (I know tons of things will break if `${pkgs.coreutils}` starts containing a space, but at least not this code.)
