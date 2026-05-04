From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Mon, 04 May 2026 18:24:48 +0000
Message-ID: <515962.rc3183605415@nixpkgs.nixlore.dev>
In-Reply-To: <515962.rc3178509028@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.rc3178509028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3183605415
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
> @@ -1,66 +1,100 @@
>  {
> -  stdenvNoCC,
> +  stdenv,
>    lib,
> -  fetchurl,
> +  fetchFromGitHub,
>    makeWrapper,

Unfortunately, if i use `makeBinaryWrapper`, then the binary no longer works:

```sh
$ ./result/bin/signal-cli login
Error: Could not find or load main class org.asamk.signal.Main
Caused by: java.lang.ClassNotFoundException: org.asamk.signal.Main
```

I'm not sure how to fix, so I would keep using `makeWrapper`.
