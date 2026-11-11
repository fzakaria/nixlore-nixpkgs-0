From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 20:02:09 +0000
Message-ID: <586342.rc4542685850@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542674537@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542674537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542685850
X-GitHub-Login: MiniHarinn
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

I did simplify it a bit, but i did verified that it still works as intended. Also i changed it from `installCheckPhase` to just `checkPhase`, it matches what it was doing.
