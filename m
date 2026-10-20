From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Tue, 20 Oct 2026 19:10:19 +0000
Message-ID: <433911.rc4329140449@nixpkgs.nixlore.dev>
In-Reply-To: <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev> <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#discussion_r4329140449
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togo/package.nix b/pkgs/by-name/to/togo/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-7dlari3pjk/DXVwsdeHNbkulo6MlraRlFTMw5xHxxJk=";
> +  };
> +
> +  vendorHash = "sha256-WXQXJrpsFDtJ081cSUOu2pAS2S+bT+3fS4Cyb9qFfCk=";
> +
> +  ldflags = [ "-s" ];
> +

```suggestion
  vendorHash = "sha256-WXQXJrpsFDtJ081cSUOu2pAS2S+bT+3fS4Cyb9qFfCk=";

  nativeBuildInputs = [ installShellFiles ];

  ldflags = [ "-s" ];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
  for shell in bash fish zsh; do
    installShellCompletion --cmd togo --$shell <($out/bin/togo completion $shell)
  done
'';
```
