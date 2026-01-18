From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sun, 18 Jan 2026 18:17:21 +0000
Message-ID: <481022.rc2702616639@nixpkgs.nixlore.dev>
In-Reply-To: <481022.rc2702369196@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.rc2702369196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2702616639
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -18,6 +19,10 @@ mkKdeDerivation {
>      (replaceVars ./hardcode-sshfs-path.patch {
>        sshfs = lib.getExe sshfs;
>      })
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Fixes macOS build by disabling incompatible D-Bus interfaces, plugins, and tests
> +    ./darwin-compatibility.patch

AFAIK, Windows and macOS builds are done via KDE's package manager named `craft` which contains patches to their own libraries... Maybe kdeconnect has the same story.
