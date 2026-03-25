From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asccli: init at 1.0.1
Date: Wed, 25 Mar 2026 16:50:11 +0000
Message-ID: <501799.rc2989634405@nixpkgs.nixlore.dev>
In-Reply-To: <501799.rc2984479645@nixpkgs.nixlore.dev>
References: <501799@nixpkgs.nixlore.dev> <501799.rc2984479645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501799#discussion_r2989634405
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asccli/package.nix b/pkgs/by-name/as/asccli/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  nativeCheckInputs = [ git ];
> +  checkFlags =
> +    let
> +      skippedTests = [

Doing `__darwinAllowLocalNetworking = true;` was enough to lower the skipped tests to only 5 when sandbox is on. Adding `ASC_BYPASS_KEYCHAIN=1` per docs. Updated to 0.46.1.
