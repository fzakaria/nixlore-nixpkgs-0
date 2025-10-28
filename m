From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacon-ls: init at 0.23.0
Date: Tue, 28 Oct 2025 22:09:33 +0000
Message-ID: <456597.rc2471194412@nixpkgs.nixlore.dev>
In-Reply-To: <456597.patch.798eabea8097@nixpkgs.nixlore.dev>
References: <456597@nixpkgs.nixlore.dev> <456597.patch.798eabea8097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456597#discussion_r2471194412
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacon-ls/package.nix b/pkgs/by-name/ba/bacon-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bacon-ls";
> +  version = "0.23.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crisidev";
> +    repo = pname;
> +    rev = version;

Using `version` directly as the git `rev` assumes that the repository tags releases as plain version strings. This can fail if tags use a different format (e.g., 'v0.23.0' instead of '0.23.0'). Consider using `rev = \"v${version}\";` or verifying the actual tag format in the upstream repository to ensure robustness.
```suggestion
    rev = "v${version}";
```
