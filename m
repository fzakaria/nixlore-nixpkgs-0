From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: drop wrapper
Date: Tue, 08 Dec 2026 14:20:10 +0000
Message-ID: <599237.rc4842154068@nixpkgs.nixlore.dev>
In-Reply-To: <599237.rc4841302905@nixpkgs.nixlore.dev>
References: <599237@nixpkgs.nixlore.dev> <599237.rc4841302905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599237#discussion_r4842154068
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208142010.M1u-6zvpXBd7rsPks9elBz9DVDZQaSvftVu_UWes03A@z>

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

It's been a long time but if I remember correctly, the wrapper was required to make it work in aaaaxy. aaaaxy is a game which lists the licenses of different pieces of software in its credits. You can try to remove the wrapper and see if the credits still list the licenses as before.
