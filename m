From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twingate: 2026.160.6555 -> 2026.190.6704
Date: Sun, 12 Jul 2026 14:38:32 +0000
Message-ID: <539971.rc3566498861@nixpkgs.nixlore.dev>
In-Reply-To: <539971.patch.439102a0e388@nixpkgs.nixlore.dev>
References: <539971@nixpkgs.nixlore.dev> <539971.patch.439102a0e388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539971#discussion_r3566498861
X-GitHub-Login: pbsds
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

please revert this change
