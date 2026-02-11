From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: modernize
Date: Wed, 11 Feb 2026 16:38:06 +0000
Message-ID: <489429.rc2794308003@nixpkgs.nixlore.dev>
In-Reply-To: <489429.rc2793731296@nixpkgs.nixlore.dev>
References: <489429@nixpkgs.nixlore.dev> <489429.rc2793731296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489429#discussion_r2794308003
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -97,16 +98,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

I disagree. By having this in the build, it is more immediately obvious when an update happens and something unexpected happens. For example, if the version number is not updated, we know that we should probably file an issue upstream.

Or, worst case scenario, a malicious actor updates upstream but neglects to change the version number, we are more likely to investigate a hard failure than a soft failure.
