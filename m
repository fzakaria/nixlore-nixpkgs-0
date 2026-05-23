From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 23 May 2026 21:16:45 +0000
Message-ID: <461881.rc3293492618@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3293492618
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-GNinja"
> +    "-DLauncher_QT_VERSION_MAJOR=${lib.versions.major kdePackages.qtbase.version}"
> +    "-DLauncher_BUILD_PLATFORM=nixpkgs"
> +  ]
> +  ++ lib.optionals enableLTO [ "-DENABLE_LTO=on" ]
> +  ++ lib.optionals (!builtins.isNull msaClientID) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]

Generally avoid `isNull`. It's mostly useful only when passing predicate functions around.

```suggestion
  ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
```
