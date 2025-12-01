From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgeraser: init at 1.4.2
Date: Mon, 01 Dec 2025 02:44:14 +0000
Message-ID: <466279.rc2575465129@nixpkgs.nixlore.dev>
In-Reply-To: <466279.patch.5786b2dfc18c@nixpkgs.nixlore.dev>
References: <466279@nixpkgs.nixlore.dev> <466279.patch.5786b2dfc18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466279#discussion_r2575465129
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgeraser/package.nix b/pkgs/by-name/tg/tgeraser/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pyasn1
> +    rsa
> +    telethon
> +  ];
> +
> +  pythonImportsCheck = [ "tgeraser" ];
> +
> +  versionCheckProgramArg = "--version";

```suggestion

  dependencies = with python3Packages; [
    docopt
    pyaes
    pyasn1
    rsa
    telethon
  ];

  pythonImportsCheck = [ "tgeraser" ];

  nativeCheckInputs = [ versionCheckHook ];

  versionCheckProgramArg = "--version";
```
