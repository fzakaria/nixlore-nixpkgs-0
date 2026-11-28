From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Sat, 28 Nov 2026 19:56:33 +0000
Message-ID: <593521.rc4728587536@nixpkgs.nixlore.dev>
In-Reply-To: <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4728587536
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -1,100 +1,81 @@
> [...]
> -      postInstall = ''
> -        install -Dm644 *.{odt,ods,pdf,xlsx} -t "$out/share/doc/${pname}" || true  # install docs if any
> +      # Remove all files except selected
> +      patchPhase = ''
> +        mkdir keep
> +        cp ${pattern} keep
> +        find . -type f -delete -maxdepth 1
> +        ls keep

If we're overriding an entire phase, this should start with `runHook prePatch` and end with `runHook postPatch` (or the equivalents if this gets switched to a different phase per my other comment).
