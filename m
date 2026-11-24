From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailhog: use binary wrapper for sendmail
Date: Tue, 24 Nov 2026 19:28:35 +0000
Message-ID: <592681.rc4685387296@nixpkgs.nixlore.dev>
In-Reply-To: <592681.rc4685269726@nixpkgs.nixlore.dev>
References: <592681@nixpkgs.nixlore.dev> <592681.rc4685269726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592681#discussion_r4685387296
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
> @@ -18,9 +18,16 @@ let
> [...]
>  
> -  mhsendmail = pkgs.writeShellScriptBin "mailhog-sendmail" ''
> -    exec ${lib.getExe pkgs.mailhog} sendmail $@
> -  '';
> +  mhsendmail =
> +    pkgs.runCommand "mailhog-sendmail"
> +      {
> +        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

Ack, I followed what was in https://github.com/NixOS/nixpkgs/blob/d5c5e2c77221641a550dd43f0f958e94e22a9178/nixos/modules/programs/gamescope.nix#L68 since it looked similar, but that makes sense too, thanks!

Applied.
