From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Wed, 21 Jan 2026 22:18:43 +0000
Message-ID: <474068.rc2714554508@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2713971831@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2713971831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2714554508
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  vendorHash = "sha256-xln/WmZbi0+rHqMMHRgt0ar/EaBDNscCsd/NckJZnMw=";
> +  proxyVendor = true;
> +  subPackages = [ "cmd/app" ];
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"

@Hythera Can you elaborate on why `version` is preferable over `src.rev` here? Since the version is already being provided as `main.appVersion`, I would have expected that it would be ideal for `main.commit` to refer to the specific commit.
