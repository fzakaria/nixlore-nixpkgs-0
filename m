From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2026.160.6555 -> 2026.239.6882
Date: Tue, 15 Sep 2026 09:43:00 +0000
Message-ID: <557145.rc4014202878@nixpkgs.nixlore.dev>
In-Reply-To: <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
References: <557145@nixpkgs.nixlore.dev> <557145.patch.6151c25fc4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557145#discussion_r4014202878
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
> @@ -49,14 +49,16 @@ stdenv.mkDerivation rec {
> [...]
> +    # Expose the user-facing `twingate` command (no update-alternatives under Nix).
> +    ln -s twingate-classic $out/bin/twingate
>    '';
>  
>    passthru.tests = { inherit (nixosTests) twingate; };
>  
> -  meta = {
> +  meta = with lib; {

this is an [anti-pattern](https://nix.dev/guides/best-practices#with-attrset-expression), please leave this as it is :)
