From: "fredrikr79" <fredrikr79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: add passwordFile and usernameFile option
Date: Tue, 29 Sep 2026 06:58:21 +0000
Message-ID: <567896.rc4130526352@nixpkgs.nixlore.dev>
In-Reply-To: <567896.patch.f289efe7c42b@nixpkgs.nixlore.dev>
References: <567896@nixpkgs.nixlore.dev> <567896.patch.f289efe7c42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567896#discussion_r4130526352
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -262,6 +272,20 @@ in
> [...]
> +          If password path is set, username path also needs to be set.
> +          You can set this with `hardware.printers.ensurePrinters.<name>.usernameFile`
> +        '';
> +      }
> +      {
> +        assertion = lib.any (p: (p.usernameFile != null -> p.passwordFile != null)) cfg.ensurePrinters;
> +        message = ''
> +          If password path is set, username path also needs to be set.

```suggestion
          If username path is set, password path also needs to be set.
```
