From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 07:56:53 +0000
Message-ID: <586342.rc4547757512@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542690649@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542690649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547757512
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  postPatch = ''
> +    for test in tests/*.py; do
> +      if grep -q '^import pyemf$' "$test"; then
> +        substituteInPlace "$test" \
> +          --replace-fail "import pyemf" "import pyemf3 as pyemf"
> +      fi
> +    done
> +  '';

Since broken imports are the upstream's issue, I opened a PR https://github.com/jeremysanders/pyemf3/pull/7 and re-implemented this fix as a patch instead to make the intention clearer.
