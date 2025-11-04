From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: fix non-deterministic builds on darwin
Date: Tue, 04 Nov 2025 04:26:41 +0000
Message-ID: <458002.rc2488604311@nixpkgs.nixlore.dev>
In-Reply-To: <458002.patch.aef812c6e38f@nixpkgs.nixlore.dev>
References: <458002@nixpkgs.nixlore.dev> <458002.patch.aef812c6e38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458002#discussion_r2488604311
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
> @@ -120,6 +120,10 @@ python.pkgs.buildPythonApplication rec {
>      "test_get_keys_dir"
>      "test_get_security_dir"
>      "test_get_config_dir"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
