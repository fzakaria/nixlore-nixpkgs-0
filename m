From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.foreign-env: 0-unstable-2020-02-09 -> 0-unstable-2023-08-23
Date: Thu, 01 Jan 2026 08:35:28 +0000
Message-ID: <475471.rc2656175706@nixpkgs.nixlore.dev>
In-Reply-To: <475471.rc2656174883@nixpkgs.nixlore.dev>
References: <475471@nixpkgs.nixlore.dev> <475471.rc2656174883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475471#discussion_r2656175706
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/foreign-env/default.nix b/pkgs/shells/fish/plugins/foreign-env/default.nix
> @@ -2,35 +2,26 @@
> [...]
> -  patches = [ ./suppress-harmless-warnings.patch ];
> -
> -  preInstall = ''
> -    sed -e "s|sed|${gnused}/bin/sed|" \
> -        -e "s|bash|${bash}/bin/bash|" \
> -        -e "s|\| tr|\| ${coreutils}/bin/tr|" \
> -        -i functions/*
> -  '';

Oh, you are right.  We can still keep the `bash` one.

The plugin has gone through a rewrite so the other two are no longer used.
