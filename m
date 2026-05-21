From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: remove llfuse dependency; python313Packages.llfuse: drop
Date: Thu, 21 May 2026 12:16:38 +0000
Message-ID: <522185.rc3281054516@nixpkgs.nixlore.dev>
In-Reply-To: <522185.patch.670c599645c4@nixpkgs.nixlore.dev>
References: <522185@nixpkgs.nixlore.dev> <522185.patch.670c599645c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522185#discussion_r3281054516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
> @@ -73,7 +73,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
>    dependencies = with python.pkgs; [
>      msgpack
>      packaging
> -    (if stdenv.hostPlatform.isLinux then pyfuse3 else llfuse)
> +    pyfuse3

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform. isLinux [
    pyfuse3
```
