From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sun, 18 Jan 2026 18:03:58 +0000
Message-ID: <481022.rc2702609030@nixpkgs.nixlore.dev>
In-Reply-To: <481022.rc2702369196@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.rc2702369196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2702609030
X-GitHub-Login: K900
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

So, go talk to upstream and ask?
