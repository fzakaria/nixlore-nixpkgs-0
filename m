From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 20:01:02 +0000
Message-ID: <586342.rc4542674537@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.dd4fcdf05b72@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.dd4fcdf05b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542674537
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

```suggestion
  checkPhase = ''
	  runHook preCheck
	
	  pushd tests
	  sed -i 's/^import pyemf$/import pyemf3 as pyemf/' ./*.py
	  for expected in orig/*.emf; do
	    name=$(basename "$expected" .emf)
	    python "$name.py"
	    cmp "$name.emf" "$expected"
	    python -c 'import sys, pyemf3; e = pyemf3.EMF(); e.load(sys.argv[1]); e.save(sys.argv[2])' \
	      "$expected" "$name.roundtrip.emf"
	    cmp "$name.roundtrip.emf" "$expected"
	  done
	  popd
	
	  runHook postCheck
  '';
```
