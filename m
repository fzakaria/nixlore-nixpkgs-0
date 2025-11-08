From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-winrm-py: init at 1.5.0
Date: Sat, 08 Nov 2025 22:43:24 +0000
Message-ID: <459876.rc2507336868@nixpkgs.nixlore.dev>
In-Reply-To: <459876.patch.fa819afd505d@nixpkgs.nixlore.dev>
References: <459876@nixpkgs.nixlore.dev> <459876.patch.fa819afd505d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459876#discussion_r2507336868
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      gssapi
> +      pyspnego
> +      krb5
> +    ];
> +
> +  # Add the C library if Kerberos is enabled
> +  buildInputs = lib.optionals enableKerberos [ libkrb5 ];
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
