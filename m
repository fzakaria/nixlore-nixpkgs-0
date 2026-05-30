From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 17:36:53 +0000
Message-ID: <461881.rc3329078568@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329078568
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    "return vstr;"
> +    "return vstr + \"+NixOS\";"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
> +    "--replace-fail"
> +    "set(INSTALL_BUNDLE \"full\")"
> +    "set(INSTALL_BUNDLE \"nodeps\")"
> +  ]

@khaneliman's [suggestion](https://github.com/NixOS/nixpkgs/pull/461881/changes#r3329024805) was patching `CMakeLists.txt`. _This_ flags list is used to patch `BuildConfig.cpp`.

If you want to use the cli-flags list pattern, we need a separate `substituteCMakeListsFlags` list attribute and a second "if the bash array is non-empty, substitute the file" script.
