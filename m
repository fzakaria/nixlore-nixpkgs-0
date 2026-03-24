From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Tue, 24 Mar 2026 02:10:03 +0000
Message-ID: <489469.rc2978585757@nixpkgs.nixlore.dev>
In-Reply-To: <489469.rc2976846005@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.rc2976846005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2978585757
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -132,6 +132,12 @@ in
>    ###### implementation
>  
>    config = mkIf config.console.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.loginOptions != null -> cfg.autologinUser == null;
> +        message = "services.getty.autoLoginUser has no effect when services.getty.loginOptions is set.";

​This assertion is not entirely accurate. While \u within --login-options is correctly expanded, the --autologin flag fails to append -f automatically when --login-options is defined. Thus, it is not strictly "has no effect," but manually adding -f to the login options remains necessary.
