From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Tue, 04 Nov 2025 21:48:10 +0000
Message-ID: <447549.rc2492136235@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684374@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2492136235
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rA3HLO4sD8UmcebGGFxyg0zFpDHCzFHjHwMxPw8MiRU=";
> +  };
> +  vendorHash = "sha256-NhXgWuxSuurP46DBWOviFzCINJKaTb1mINRYeYcnnH8=";
> +
> +  subPackages = [ "cmd/tfctl" ];
> +  ldflags = [
> +    "-X main.BuildSHA=${finalAttrs.src.rev}"

I ended up fixing this by implementing a custom update script: 45d690fa57a0c0168617cb05e6708b019d9315f6
