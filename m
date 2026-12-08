From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: drop wrapper
Date: Tue, 08 Dec 2026 13:17:26 +0000
Message-ID: <599237.rc4841328175@nixpkgs.nixlore.dev>
In-Reply-To: <599237.rc4841302905@nixpkgs.nixlore.dev>
References: <599237@nixpkgs.nixlore.dev> <599237.rc4841302905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599237#discussion_r4841328175
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208131726.t_bxK8Fggz6wGWQz74gbQOSzuGwCF9ifbj-4vuwBPLI@z>

> diff --git a/pkgs/by-name/go/go-licenses/package.nix b/pkgs/by-name/go/go-licenses/package.nix
> @@ -1,56 +1,33 @@
> [...]
> -
> -    # workaround empty output when GOROOT differs from built environment
> -    # see https://github.com/google/go-licenses/issues/149
> +  postBuild = ''
> +    rm $out/bin/go-licenses
> +    cp ${lib.getExe go-licenses-unwrapped} $out/bin/go-licenses
>      wrapProgram "$out/bin/go-licenses" \
>        --set GOROOT '${go}/share/go'

Yeah this seems to be a workaround to make sure `go-licenses` *always* finds a Go when the user is holding it wrong. I can't think of a situation where you're running this but you haven't set up your environment for Go yet.
