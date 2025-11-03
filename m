From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Mon, 03 Nov 2025 20:27:53 +0000
Message-ID: <447549.rc2487765818@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684374@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2487765818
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

I tested it and you seem to be correct. However I'm not sure what the best way to solve this. A fast search seems like other packages solves this differently:

- [sensu-go](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/sensu-go/default.nix#L18): Hard codes the hash in the derivation. This I assume isn't compatible with nixpkgs-update and will require manual handling on update.
- [rare-regex](https://github.com/NixOS/nixpkgs/blob/bedc5b37169ea93a66c222ae2d77b91adc5a5505/pkgs/by-name/ra/rare-regex/package.nix#L33): Uses same approach as here.

What option would you prefer, or do you reckon there is a better way?
