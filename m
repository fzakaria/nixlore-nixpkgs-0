From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Mon, 29 Sep 2025 18:27:43 +0000
Message-ID: <446990.rc2388862648@nixpkgs.nixlore.dev>
In-Reply-To: <446990.rc2386392643@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.rc2386392643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2388862648
X-GitHub-Login: RossSmyth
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

The "proper" way to do it is to call the source file with `callPackages`
