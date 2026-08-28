From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: Replace enableMessageLogging with messageStoreDriver
Date: Fri, 28 Aug 2026 20:02:46 +0000
Message-ID: <552962.rc3883662031@nixpkgs.nixlore.dev>
In-Reply-To: <552962.patch.37e9ec2cce21@nixpkgs.nixlore.dev>
References: <552962@nixpkgs.nixlore.dev> <552962.patch.37e9ec2cce21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552962#discussion_r3883662031
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -34,6 +36,13 @@ let
>    '';
>  in
>  {
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "services" "soju" "enableMessageLogging" ] ''
> +      Set the enum services.soju.messageStoreDriver instead. A value of "fs" is equivalent to the
> +      previous default of setting enableMessageLogging to true. A value of "memory" is equivalent to
> +      false.'')

Maybe it's possible to do more graceful migration like this, and add the migration notes to the release note entry?


```suggestion
    (lib.mkChangedOptionModule [ "services" "soju" "enableMessageLogging" ] [ "services" "soju" "messageStoreDriver" ] (
      config: if config.services.soju.enableMessageLogging then "fs" else "memory"
    )
```
