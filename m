From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proton-cli: init at 1.9.0
Date: Mon, 29 Jun 2026 11:06:54 +0000
Message-ID: <517435.rc3491210594@nixpkgs.nixlore.dev>
In-Reply-To: <517435.patch.97c4ea081243@nixpkgs.nixlore.dev>
References: <517435@nixpkgs.nixlore.dev> <517435.patch.97c4ea081243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435#discussion_r3491210594
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = proton-cli;
> +      command = "proton-cli --version";
> +      version = finalAttrs.version;
> +    };

Consider using [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) instead (reasoning [here](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-packages))
