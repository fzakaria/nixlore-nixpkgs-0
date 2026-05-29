From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Fri, 29 May 2026 19:53:51 +0000
Message-ID: <461881.rc3326608064@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3326608064
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +          if (finalAttrs.src.rev or null) != null then finalAttrs.src.rev else "@Launcher_GIT_COMMIT@"
> +        } \
> +        --replace-fail "@Launcher_GIT_TAG@" ${
> +          if (finalAttrs.src.tag or null) != null then finalAttrs.src.tag else "@Launcher_GIT_TAG@"
> +        } \
> +        --replace-fail "@Launcher_GIT_REFSPEC@" ${
> +          if (finalAttrs.src.ref or null) != null then finalAttrs.src.ref else "@Launcher_GIT_REFSPEC@"
> +        } \

Sorry, I missed in my first review that we should be handling shell argument syntax if directly interpolating overridable values:

E.g. `lib.escapeShellArg (if (finalAttrs.src.rev or null) != null then finalAttrs.src.rev else "@Launcher_GIT_COMMIT@")`

However, it also feels like there's a more elegant way to do this, e.g. leveraging `__structuredAttrs` to create an `args` bash array. I'd personally do something like:

```nix
substituteBuildConfigCppFlags = [
  "--replace-fail"
  "return vstr;"
  "return vstr + \"-NixOS\";"
]
++ lib.optionals ((finalAttrs.src.rev or null) != null) [
  "--replace-fail"
  "@Launcher_GIT_COMMIT@"
  finalAttrs.src.rev
]
++ lib.optionals ((finalAttrs.src.tag or null) != null) [
  "--replace-fail"
  "@Launcher_GIT_TAG@"
  finalAttrs.src.tag
]
++ lib.optionals ((finalAttrs.src.ref or null) != null) [
  "--replace-fail"
  "@Launcher_GIT_REFSPEC@"
  finalAttrs.src.ref
];

postPatch = ''
  if [ ''${#substituteBuildConfigCppFlags[@]} -gt 0 ]; then
    substituteInPlace buildconfig/BuildConfig.cpp.in "''${substituteBuildConfigCppFlags[@]}"
  fi
'';
```
