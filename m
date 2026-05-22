From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Fri, 22 May 2026 21:29:08 +0000
Message-ID: <519925.rc3291298211@nixpkgs.nixlore.dev>
In-Reply-To: <519925.rc3291118697@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev> <519925.rc3291118697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#discussion_r3291298211
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -90,12 +90,13 @@ buildPythonPackage (finalAttrs: {
>          --replace-fail 'yield ("triton.profiler", "third_party/proton/proton")' 'pass' \
>          --replace-fail "curr_version.group(1) != version" "False"
>      ''
> -    # Use our `cmakeFlags` instead and avoid downloading dependencies
> +    # Use our `cmakeFlags` instead and avoid downloading dependencies.
>      + ''
> +      sed -i "1s;^;import nix_drv_env;" setup.py

@kirillrdy the new package is my fault/responsibility: my annoyance was that you have to make sure that `json` and `os` have been imported before, and both sed and bash are ugly for prepending stuff to files... It will get repetitive, because there was a whole bunch of packages that were previously patched to `os.environ["cmakeFlags"].split()` and would now need to read the structured inputs. There isn't much to be done in the bash hook, because the pattern/the `s///` sed expression is going to be different every time.

Wdyt?
