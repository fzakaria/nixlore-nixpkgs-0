From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 16:13:30 +0000
Message-ID: <442910.rc2349492182@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2348997874@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2348997874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349492182
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/documentation.nix b/pkgs/servers/nextcloud/documentation.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -r user_manual/_build/html/en $out/user
> +    cp -r user_manual/_build/pdf/NextcloudUserManual.pdf "$out/Nextcloud Manual.pdf"
> +    cp -r admin_manual/_build/html/release $out/admin
> +  '';

It's not a derivation that is accessible through pkgs, I just put it into a separate file to make the main one less polluted. So I think adding meta should not be necessary, no?
