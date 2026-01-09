From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Fri, 09 Jan 2026 14:05:55 +0000
Message-ID: <477208.rc2676315707@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2676315707
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -418,6 +418,7 @@ lib.extendMkDerivation {
>            optional-dependencies
>            ;
>          updateScript = nix-update-script { };
> +        ${if attrs.stdenv or null != null then "__stdenvPythonCompat" else null} = attrs.stdenv;

Should this be:


```suggestion
        ${if attrs.stdenv or null != stdenv then "__stdenvPythonCompat" else null} = attrs.stdenv;
```

Or


```suggestion
        ${if attrs? stdenv && attrs.stdenv != stdenv then "__stdenvPythonCompat" else null} = attrs.stdenv;
```

Otherwise, we risk inf-rec. After the compatibility override is applied, `attrs.stdenv` will still be present, but it'll no longer be different.

This does make me realise that we won't warn if someone does `buildPythonPackage (finalAttrs: { inherit stdenv; })` with a stdenv that happens to already equal the default, but I don't think we can avoid that without additional hacks.
