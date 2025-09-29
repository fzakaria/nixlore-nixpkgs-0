From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Mon, 29 Sep 2025 05:58:47 +0000
Message-ID: <446990.rc2386788844@nixpkgs.nixlore.dev>
In-Reply-To: <446990.rc2386392643@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.rc2386392643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386788844
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -116,5 +117,20 @@ stdenv.mkDerivation {
>          lib.optionalString (!stdenv.buildPlatform.isDarwin) "pkgsCross.aarch64-darwin."
>        }${pname} "$version" --file=./pkgs/applications/networking/instant-messengers/discord/default.nix --version-key=${branch}
>      '';
> +
> +    tests = {
> +      withVencord = self.override {

You can't override `finalAttrs.finalPackage`.

Edit: Also, what makes this invalid exactly? We are only referencing `self` within passthru so the derivation itself isn't touched here
