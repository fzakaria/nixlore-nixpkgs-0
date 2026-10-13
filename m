From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Tue, 13 Oct 2026 08:39:36 +0000
Message-ID: <572090.rc4256479917@nixpkgs.nixlore.dev>
In-Reply-To: <572090.rc4253162772@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev> <572090.rc4253162772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#discussion_r4256479917
X-GitHub-Login: ShamrockLee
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

They are converted by PR #479520 two weeks after we document `buildPythonPackage`'s `finalAttrs` usage in PR #477149 :upside_down_face:

Maybe I should document this explicitly next time I change it.
