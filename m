From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Mon, 19 Oct 2026 09:07:16 +0000
Message-ID: <575605.rc4312058532@nixpkgs.nixlore.dev>
In-Reply-To: <575605.patch.30787727de37@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev> <575605.patch.30787727de37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#discussion_r4312058532
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -239,7 +241,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  makeWrapperArgs = [
> +    "--set FRONTEND_BUILD_DIR ${frontend}/share/open-webui"
> +    # Subprocesses spawned at runtime (e.g. the RRULE parser) do not inherit
> +    # the Python path configured via site.addsitedir in the wrapper, causing
> +    # ImportErrors and silent failures (e.g. "Invalid RRULE: ").  Expose the
> +    # complete runtime dependency tree as PYTHONPATH so child processes can
> +    # find all required modules.  See https://github.com/NixOS/nixpkgs/issues/574466
> +    "--set PYTHONPATH ${python3Packages.makePythonPath pyDeps}"

 I've tried this out by setting `services.open-webui.package` to the package from importing this rev and it fails to build with
```
Builder called die: makeWrapper doesn't understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
```

Should this be
```suggestion
    "--set" "FRONTEND_BUILD_DIR" "${frontend}/share/open-webui"
    # Subprocesses spawned at runtime (e.g. the RRULE parser) do not inherit
    # the Python path configured via site.addsitedir in the wrapper, causing
    # ImportErrors and silent failures (e.g. "Invalid RRULE: ").  Expose the
    # complete runtime dependency tree as PYTHONPATH so child processes can
    # find all required modules.  See https://github.com/NixOS/nixpkgs/issues/574466
    "--set" "PYTHONPATH" "${python3Packages.makePythonPath pyDeps}"
```
?
I'm a bit confused as it worked before, so maybe I'm on a wrong track here.
