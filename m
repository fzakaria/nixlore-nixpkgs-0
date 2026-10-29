From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hokum: init at 0.1.3
Date: Thu, 29 Oct 2026 19:32:11 +0000
Message-ID: <580575.rc4416993195@nixpkgs.nixlore.dev>
In-Reply-To: <580575.rc4416425661@nixpkgs.nixlore.dev>
References: <580575@nixpkgs.nixlore.dev> <580575.rc4416425661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580575#discussion_r4416993195
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hokum/package.nix b/pkgs/by-name/ho/hokum/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  desktopItems = [ "packaging/hokum.desktop" ];
> +
> +  postInstall = ''
> +    # Use store paths for D-Bus and systemd activation, including the shell condition.
> +    substituteInPlace packaging/hokum.service \
> +      --replace-fail /bin/sh ${runtimeShell} \
> +      --replace-fail /usr/bin/hokum $out/bin/hokum
> +    substituteInPlace packaging/app.hokum.Notifications.service \

Agreed. Moved the service-file substitutions into `postPatch`, keeping installation and wrapping in `postInstall`, so `--replace-fail` catches upstream changes before compilation. Fixed in d8892a44494f8ca6eb99835816ce7cace40ea002.
