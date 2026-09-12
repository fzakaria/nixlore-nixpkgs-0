From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:28:12 +0000
Message-ID: <559250.rc3996499899@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996499899
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/package.nix b/pkgs/by-name/mo/mojo-bin/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    release.common.mblack
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    autoAddDriverRunpath
> +    makeWrapper
> +    unzip

These hooks are specific to ELF/Linux binaries, so we should be keeping them Linux-only.

```suggestion
    makeWrapper
    unzip
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    autoPatchelfHook
    autoAddDriverRunpath
```
