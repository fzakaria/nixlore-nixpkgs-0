From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: fix mouse input being dropped on X11
Date: Sun, 29 Nov 2026 11:09:30 +0000
Message-ID: <589424.rc4731132353@nixpkgs.nixlore.dev>
In-Reply-To: <589424.patch.1ae9e0916c30@nixpkgs.nixlore.dev>
References: <589424@nixpkgs.nixlore.dev> <589424.patch.1ae9e0916c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589424#discussion_r4731132353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -159,6 +159,13 @@ flutter329.buildFlutterApplication rec {
> [...]
>    ];
>  
> +  # Since 1.5.0 the vendored libxdo-sys is replaced by libs/libxdo-sys-stub,
> +  # which dlopen()s libxdo at runtime, so nothing links it and its directory
> +  # never reaches the loader's search path. Every xdo call then fails silently
> +  # and all mouse input is dropped. buildDartApplication's fixup hook exists for
> +  # exactly this case and adds these to the wrapper's LD_LIBRARY_PATH.
> +  runtimeDependencies = [ xdotool ];

You'll need autoPatchelfHook or manual wrapping to make this work, I suppose. Did you test functionality yourself?
