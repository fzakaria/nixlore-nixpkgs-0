From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli-pac: 0.39.0 -> 0.37.2
Date: Tue, 09 Dec 2025 08:59:12 +0000
Message-ID: <461118.c3631101460@nixpkgs.nixlore.dev>
In-Reply-To: <461118@nixpkgs.nixlore.dev>
References: <461118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461118#issuecomment-3631101460
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked AI to investigate the issue (so with a grain of salt):
> 
> > The package uses nix-update-script { } with no arguments, which means it uses the default behavior.
> > The nix-update-script defaults to sorting by release date, not semantic version. Since 0.37.2 was published more recently, it's being detected as the "latest" release.
> 
> > The fix: You need to configure the updateScript to use version comparison instead of date comparison. This can be done by passing extra arguments to
> > nix-update-script:
> 
> ```nix
>    passthru.updateScript = nix-update-script {
>      extraArgs = [ "--version-regex" "v([0-9.]+)" ];
>    };
> ```
> 
> > Or potentially use a custom updateScript that explicitly handles their branching strategy.

Should we try that @netbrain ?
