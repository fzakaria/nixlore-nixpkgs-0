From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Mon, 23 Mar 2026 18:33:31 +0000
Message-ID: <489469.rc2976846005@nixpkgs.nixlore.dev>
In-Reply-To: <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.patch.be703cf473ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2976846005
X-GitHub-Login: alyssais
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

This assertion has broken my config, and as far as I can tell, it's just not true, is it?

https://github.com/NixOS/nixpkgs/blob/be703cf473ba101b1c1e7548502245b1bc3cfa93/nixos/modules/services/ttys/getty.nix#L17-L24
