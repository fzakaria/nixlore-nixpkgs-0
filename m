From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/treewide: use security.pam.pam_unixModulePath everywhere
Date: Mon, 29 Jun 2026 07:28:38 +0000
Message-ID: <535402.rc3489966840@nixpkgs.nixlore.dev>
In-Reply-To: <535402.rc3480247674@nixpkgs.nixlore.dev>
References: <535402@nixpkgs.nixlore.dev> <535402.rc3480247674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535402#discussion_r3489966840
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -567,17 +567,17 @@ in
> [...]
>            password = utils.pam.autoOrderRules [
>              {
>                name = "unix";
>                control = "requisite";
> -              modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
> +              modulePath = config.security.pam.pam_unixModulePath;
>                settings.nullok = true;
> -              settings.yescrypt = true;

`account-utils` looks at `ENCRYPT_METHOD` in `/etc/login.defs` to determine the algorithm to use for password encryption: https://github.com/thkukuk/account-utils/blob/66fbd0382be49d99cb70410a4696c796684ffbf8/src/pam_unix_ng-common.c#L27-L62
If this is not set, it already defaults to `YESCRYPT`.

I believe `pam_unix.so` from "normal" pam supports that too. And we set it up in `shadow` module:
https://github.com/NixOS/nixpkgs/blob/7035d4f370664dacf5df3b64c94445b951827382/nixos/modules/programs/shadow.nix#L71-L82
https://github.com/NixOS/nixpkgs/blob/7035d4f370664dacf5df3b64c94445b951827382/nixos/modules/programs/shadow.nix#L224

So, what do you propose? Just remove the explicit `yescrypt` flag from all our pam things and trust `/etc/login.defs` is a thing?
