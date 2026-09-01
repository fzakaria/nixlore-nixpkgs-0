From: "k2on" <k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termpicker: init
Date: Tue, 01 Sep 2026 02:05:33 +0000
Message-ID: <556807.rc3900126749@nixpkgs.nixlore.dev>
In-Reply-To: <556807.rc3899729267@nixpkgs.nixlore.dev>
References: <556807@nixpkgs.nixlore.dev> <556807.rc3899729267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556807#discussion_r3900126749
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/termpicker docs --format man > termpicker.1 || true
> +    if [ -s termpicker.1 ]; then
> +      installManPage termpicker.1
> +    fi

It probably shouldn't. Fixed it
