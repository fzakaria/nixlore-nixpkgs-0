From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woeusb-ng: migrate to pyproject and modernize packaging
Date: Fri, 28 Nov 2025 14:52:02 +0000
Message-ID: <465788.rc2571906442@nixpkgs.nixlore.dev>
In-Reply-To: <465788.patch.02446bf7ef01@nixpkgs.nixlore.dev>
References: <465788@nixpkgs.nixlore.dev> <465788.patch.02446bf7ef01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465788#discussion_r2571906442
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
> @@ -30,21 +30,33 @@ buildPythonApplication rec {
>        --replace-fail "/usr/" "$out/" \
>    '';
>  
> +  buildInputs = [
> +    p7zip
> +    parted
> +    grub2
> +  ];

The packages `p7zip`, `parted`, and `grub2` are runtime dependencies (used via PATH in `preFixup`), not build-time dependencies. They should remain in `dependencies` or be moved to a runtime wrapper section, not `buildInputs` which is for compile-time dependencies.
```suggestion
  buildInputs = [ ];
```
