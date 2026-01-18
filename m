From: "KirisameLonnet" <KirisameLonnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sun, 18 Jan 2026 17:56:23 +0000
Message-ID: <481022.rc2702604441@nixpkgs.nixlore.dev>
In-Reply-To: <481022.rc2702369196@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.rc2702369196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2702604441
X-GitHub-Login: KirisameLonnet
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

As seen in the upstream kdeconnect-kde repository:
> "On Mac or Windows: Platforms other than Linux are not officially supported, as there has yet to be an official release of KDE Connect for MacOS or Windows. However, most of the features have already been ported to Windows... It hasn't yet been completely tested on MacOS, contributions and feedback are welcome!"
> 
It is currently unclear how the official macOS builds are generated from the source code, as the download page only provides the final binary app bundles.
Furthermore, as some Reddit users have reported, certain features like SMS sync are non-functional on macOS. Similar to the approach in this PR, these features should be disabled to prevent build failures caused by DBus incompatibility on macOS.
