From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: 0.7.28.2 -> 0.7.28.9
Date: Thu, 19 Nov 2026 18:06:02 +0000
Message-ID: <584776.rc4632993928@nixpkgs.nixlore.dev>
In-Reply-To: <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
References: <584776@nixpkgs.nixlore.dev> <584776.patch.8392e0e11c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584776#discussion_r4632993928
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
> @@ -26,46 +29,48 @@ buildDotnetModule {
> [...]
> -  ];
> +    # NativeFileDialogSharp
> +    gtk3
> +    glib
> +  ]
> +  # not sure why this is needed but no audio devices can be found by libbass without this
> +  ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
> +  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;

This seems like an odd thing to have in runtimeDeps.  Is it really used at runtime?
