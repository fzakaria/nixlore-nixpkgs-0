From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b4: expose misc/ source tree via passthru.src-misc & emacs & vim plugin
Date: Tue, 21 Jul 2026 09:50:36 +0000
Message-ID: <543347.rc3621103534@nixpkgs.nixlore.dev>
In-Reply-To: <543347.rc3610176554@nixpkgs.nixlore.dev>
References: <543347@nixpkgs.nixlore.dev> <543347.rc3610176554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543347#discussion_r3621103534
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b4/b4/package.nix b/pkgs/by-name/b4/b4/package.nix
> @@ -31,6 +32,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      textual
>    ];
>  
> +  passthru = {
> +    src-misc = fetchgit {
> +      url = "https://git.kernel.org/pub/scm/utils/b4/b4.git";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-NjYL3RKQpjDkU98qbXyl/cvLTJYVAfIowm8E2Rg8AgI=";

OK, I can get your hash _after_ setting `fetchSubmodules = false;`, please add it then.
