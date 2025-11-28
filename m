From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: migrate to pyproject and modernize packaging
Date: Fri, 28 Nov 2025 14:33:39 +0000
Message-ID: <465788.rc2571860864@nixpkgs.nixlore.dev>
In-Reply-To: <465788.patch.02446bf7ef01@nixpkgs.nixlore.dev>
References: <465788@nixpkgs.nixlore.dev> <465788.patch.02446bf7ef01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465788#discussion_r2571860864
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
> @@ -30,6 +30,12 @@ buildPythonApplication rec {
>        --replace-fail "/usr/" "$out/" \
>    '';
>  
> +  buildInputs = [
> +    p7zip
> +    parted
> +    grub2
> +  ];

Moving `p7zip`, `parted`, and `grub2` from `propagatedBuildInputs` to `buildInputs` may break runtime functionality. These are command-line tools that woeusb-ng calls at runtime, but they won't be automatically added to the wrapper's PATH with the current wrapping setup.

Consider either:
1. Keeping them in `dependencies` (if appropriate for non-Python runtime deps), or
2. Adding them explicitly to PATH in the wrapper, e.g.:
```nix
preFixup = ''
  makeWrapperArgs+=(
    "''${gappsWrapperArgs[@]}"
    --prefix PATH : "${lib.makeBinPath [ p7zip parted grub2 ]}"
  )
'';
```
