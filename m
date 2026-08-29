From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: Replace enableMessageLogging with messageStoreDriver
Date: Sat, 29 Aug 2026 13:50:12 +0000
Message-ID: <552962.rc3886741149@nixpkgs.nixlore.dev>
In-Reply-To: <552962.rc3883662031@nixpkgs.nixlore.dev>
References: <552962@nixpkgs.nixlore.dev> <552962.rc3883662031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552962#discussion_r3886741149
X-GitHub-Login: polyfloyd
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

TIL
