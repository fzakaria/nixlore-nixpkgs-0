From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: move top level override into package.nix
Date: Tue, 03 Feb 2026 12:15:02 +0000
Message-ID: <485704.rc2758780045@nixpkgs.nixlore.dev>
In-Reply-To: <485704.rc2756793428@nixpkgs.nixlore.dev>
References: <485704@nixpkgs.nixlore.dev> <485704.rc2756793428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485704#discussion_r2758780045
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -8,6 +8,8 @@
>    makeBinaryWrapper,
>    ninja,
>    stdenv,
> +  # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv
> +  stdenv' ? if stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else stdenv,

Yeah, that's essentially the same thought process I had. `'` seems essentially impossible for package-specific names, and only slightly more likely for "hot" names like `stdenv`.

> If we want to be extra safe maybe this could be document not adding top-level packages with `'` and/or add a nixpkgs-vet rule, but I don't think we would see new top level `package'`s anyway.

I agree, adding top-level `'` names to the package set would be a big smell. I would get behind formalising it as guidance if someone took the time to write up a PR 

Not strictly necessary, though. Clearly it's gone without saying until now 😁
