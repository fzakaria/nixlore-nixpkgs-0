From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Tue, 13 Oct 2026 00:04:48 +0000
Message-ID: <572090.rc4253417069@nixpkgs.nixlore.dev>
In-Reply-To: <572090.rc4253162772@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev> <572090.rc4253162772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#discussion_r4253417069
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macs2/package.nix b/pkgs/by-name/ma/macs2/package.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "macs2";
>    version = "2.2.9.1";
>    pyproject = true;
>  
>    src = fetchPypi {
> -    pname = lib.toUpper pname;
> -    inherit version;
> +    pname = lib.toUpper finalAttrs.pname;

The docs should probably be updated then: just above the section you linked the pattern I used is used as an example: https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-function (and at six more places in the Python manual in the context of `fetchPypi`).

Also, in this particular case the package should probably just be dropped soon, it's broken even while pinning all sorts of old stuff, and there is a MACS3 apparently. But I don't want to do that in this PR.
