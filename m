From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Fri, 09 Jan 2026 03:42:10 +0000
Message-ID: <477208.rc2674712405@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2662555626@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2662555626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2674712405
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -29,6 +29,9 @@
>    eggUnpackHook,
>    eggBuildHook,
>    eggInstallHook,
> +  # Handle overrideStdenvCompat deprecation message.
> +  # This is an implementation detail of buildPythonPackage and is subject to changes.
> +  handleMsgStdenvArg ? lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511),

> I'd ideally like to avoid merging any `handleMsgStdenvArg` workawounds. While clever, it feels unnecessarily messy.
> 
> How do you feel about keeping the test dropped until we have a `pkgs/test/eval.nix` style test system for making assertions against a nix evaluation?
> 
> That way we don't need to hackily suppress the warning _and_ we can actually test the warning itself.
> 
> This PR can then focus exclusively on its `overrideStdenvCompat` refactor.

Applied.
