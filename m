From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Tue, 20 Jan 2026 02:32:13 +0000
Message-ID: <479102.rc2706541960@nixpkgs.nixlore.dev>
In-Reply-To: <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev> <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#discussion_r2706541960
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +
> +  passthru = {
> +    sources = {
> +      "x86_64-linux" = fetchurl {
> +        url = "https://github.com/docker/cagent/releases/download/v${finalAttrs.version}/cagent-linux-amd64";

Any reason to download binary instead of building the package from source?
