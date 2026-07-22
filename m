From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spinshare: init at 3.32.1
Date: Wed, 22 Jul 2026 22:03:03 +0000
Message-ID: <544470.rc3634130774@nixpkgs.nixlore.dev>
In-Reply-To: <544470.rc3631231466@nixpkgs.nixlore.dev>
References: <544470@nixpkgs.nixlore.dev> <544470.rc3631231466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544470#discussion_r3634130774
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +in
> +(appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ makeWrapper ];

The ozone fix requires shell evaluation, I'm not sure how to make that work with `makeBinaryWrapper`
