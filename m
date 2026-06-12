From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 13:44:27 +0000
Message-ID: <531037.rc3403784021@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3403784021
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    ln -s $out/bin/${finalAttrs.name} $out/bin/sudo
> +  '';
> +
> +  meta = {
> +    description = "Shim for the sudo command that utilizes run0";
> +    mainProgram = finalAttrs.name;

```suggestion
    mainProgram = "sudo";
```
or `"run0-sudo-shim"`. making things dependent on `name` or `pname` is not recommended as that breaks overriding. `name` especially includes the version, which won't work.
