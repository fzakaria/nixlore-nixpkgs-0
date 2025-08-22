From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moar: 1.33.0 -> 2.6.1, rename to moor, modernize
Date: Fri, 22 Aug 2025 05:36:59 +0000
Message-ID: <435670.c3213098799@nixpkgs.nixlore.dev>
In-Reply-To: <435670@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670#issuecomment-3213098799
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I do not know what the issue is, and I also agree that I do not know how else to ensure cross builds are tested, and I am also aware that the Wine tests use it internally.

Aug 22, 2025 00:16:35 Seth Flynn ***@***.***>:

> 
> ***@***.**** commented on this pull request.
> 
> ----------------------------------------
> 
> In pkgs/by-name/mo/moor/package.nix[https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2292647974]:
> 
>> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.versionString=v${finalAttrs.version}"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    installManPage ./moor.1
> +  '';
> +
> +  passthru = {
> +    tests.cross-aarch64 = pkgsCross.aarch64-multiplatform.moor;
> 
> This is the first time I'm really hearing of that
> 
> I'm not exactly sure /why/ we shouldn't either. There's the evaluation performance penalty obviously, but this is only being run in OfBorg for one package. I believe that should be fine?
> 
> I'd also question how else we're supposed to ensure cross builds for packages still work without *pkgsCross*. Even in the code that was finally merged with that PR for example, *nixosTests.wine* still uses it[https://github.com/NixOS/nixpkgs/blob/185acc48e87bc64c59926668f13c3ba62e48c564/nixos/tests/wine.nix#L18-L19]. Cross build regressions are /super/ common in PRs, so this would definitely be a hole that needs to be filled
> 
> If there's something I'm missing here and this is a bigger issue, I'd really recommend documenting it @Ericson2314[https://github.com/Ericson2314]
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2292647974], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AELSM7OU2CZMFGRHFTOKRRD3O2KSHAVCNFSM6AAAAACEP6FJJKVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZTCNBTGAYTSNBXGA].
> You are receiving this because you commented.
> [Tracking image][https://github.com/notifications/beacon/AELSM7IYBPWJX7HQAFUBSTL3O2KSHA5CNFSM6AAAAACEP6FJJKWGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTV3K2V44.gif]
>
