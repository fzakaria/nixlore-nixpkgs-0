From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:53:15 +0000
Message-ID: <586342.rc4547727628@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542674537@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542674537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547727628
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    metafile.load(sys.argv[1])
> +    metafile.save(sys.argv[2])
> +    PY
> +      cmp "$testName.roundtrip.emf" "$expected"
> +    done
> +
> +    runHook postInstallCheck
> +  '';

I agree, that semantically it better suits to the `checkPhase`, while the Python builder maps `checkPhase` back to `installCheckPhase` vanishing the difference.
Also `pushd` is handy, because it avoids the round-trip Python process importing the source-tree pyemf3 merely because the repository root is its current directory.

But I find your suggested semicolon-packed `python -c` command is less readable, than a heredoc, while the code is the same. So I kept it. Tell, if I miss something important.
