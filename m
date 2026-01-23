From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.codeowners: init at 0.8.0
Date: Fri, 23 Jan 2026 11:02:04 +0000
Message-ID: <482664.rc2720747241@nixpkgs.nixlore.dev>
In-Reply-To: <482664.rc2718087203@nixpkgs.nixlore.dev>
References: <482664@nixpkgs.nixlore.dev> <482664.rc2718087203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482664#discussion_r2720747241
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codeowners/default.nix b/pkgs/development/python-modules/codeowners/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=0.12" "poetry-core" \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
> +  '';
> +
> +  build-system = [
> +    poetry-core
> +    setuptools

Upstream requires it. If I remove it, I'll also have to add it to `pythonRemoveDeps`, which I don't want to do unless we can make sure it really doesn't need `setuptools`. It's a maintenance burden because anyone updating the package version would have to re-verify this fact.
