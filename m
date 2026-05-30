From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:46:27 +0000
Message-ID: <461881.rc3329024805@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329024805
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  ];
> +
> +  # This is for metadata & branding.
> +  postPatch = ''
> +    if [ ''${#substituteBuildConfigCppFlags[@]} -gt 0 ]; then
> +      substituteInPlace buildconfig/BuildConfig.cpp.in "''${substituteBuildConfigCppFlags[@]}"
> +    fi
> +  '';

The APPLE branch hardcodes `set(INSTALL_BUNDLE "full")` (a plain `set`, shadowing `-D` overrides). `full` bundles Qt via `fixup_bundle` and breaks against nixpkgs Qt; force `nodeps`.

```suggestion
  postPatch = ''
    if [ ''${#substituteBuildConfigCppFlags[@]} -gt 0 ]; then
      substituteInPlace buildconfig/BuildConfig.cpp.in "''${substituteBuildConfigCppFlags[@]}"
    fi
  ''
  # APPLE branch hardcodes INSTALL_BUNDLE=full (bundles Qt via fixup_bundle,
  # conflicting with nixpkgs' wrapped Qt); force nodeps.
  + lib.optionalString stdenv.hostPlatform.isDarwin ''
    substituteInPlace CMakeLists.txt \
      --replace-fail 'set(INSTALL_BUNDLE "full")' 'set(INSTALL_BUNDLE "nodeps")'
  '';
```
