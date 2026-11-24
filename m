From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailhog: use binary wrapper for sendmail
Date: Tue, 24 Nov 2026 19:18:51 +0000
Message-ID: <592681.rc4685269726@nixpkgs.nixlore.dev>
In-Reply-To: <592681.patch.a610c059aa4f@nixpkgs.nixlore.dev>
References: <592681@nixpkgs.nixlore.dev> <592681.patch.a610c059aa4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592681#discussion_r4685269726
X-GitHub-Login: RTUnreal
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

```suggestion
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        meta.mainProgram = "mailhog-sendmail";
```

So the change below can be reverted.
