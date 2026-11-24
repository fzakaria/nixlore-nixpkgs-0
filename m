From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadlmidi: init at 1.6.2.1
Date: Tue, 24 Nov 2026 09:11:49 +0000
Message-ID: <592272.rc4677755277@nixpkgs.nixlore.dev>
In-Reply-To: <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
References: <592272@nixpkgs.nixlore.dev> <592272.patch.ce34f25ce756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592272#discussion_r4677755277
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libadlmidi/package.nix b/pkgs/by-name/li/libadlmidi/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    lib.optionals withHqResampler [ zita-resampler ]
> +    ++ lib.optionals withVlcPlugin [ libvlc ]
> +    ++ lib.optionals (withTools && stdenv.hostPlatform.isLinux) [ alsa-lib ]
> +    ++ lib.optionals (withTools && stdenv.hostPlatform.isDarwin) [ sdl3 ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "libADLMIDI_SHARED" true)
> +    (lib.cmakeBool "libADLMIDI_STATIC" false)

We have `stdenv.*Platform.isStatic` to check if the target configuration wants static linkage (i.e. `pkgsStatic.libadlmidi`). And sometimes users want to override these preferences on a per-package basis without messing too much with static/cross bootstrapping.

At minimum, I think smth this should be done:


```suggestion
    (lib.cmakeBool "libADLMIDI_SHARED" (!stdenv.hostPlatform.isStatic))
    (lib.cmakeBool "libADLMIDI_STATIC" stdenv.hostPlatform.isStatic)
```

…and *maybe* this should be overridable via arguments to `callPackage`:

```
  withShared ? !stdenv.hostPlatform.isStatic,
  withStatic ? stdenv.hostPlatform.isStatic,
```


```suggestion
    (lib.cmakeBool "libADLMIDI_SHARED" withShared)
    (lib.cmakeBool "libADLMIDI_STATIC" withStatic)
```
