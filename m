From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Fri, 24 Jul 2026 06:11:45 +0000
Message-ID: <502031.rc3643298261@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3643298261
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,86 @@
> [...]
> -  nativeCheckInputs = with python3.pkgs; [
> +  nativeCheckInputs = with python313Packages; [
> +    pytest-asyncio
>      pytestCheckHook
>    ];
>  
> +  disabledTestPaths = [
> +    # Click no longer accepts CliRunner(mix_stderr = false).

Again, would be nice if upstream was aware of these failures with the `click` version we provide, especially if you don't add `click` to `pythonRelaxDeps`.
