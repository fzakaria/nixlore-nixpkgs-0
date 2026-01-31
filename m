From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parseable: 2.5.1 -> 2.5.10
Date: Sat, 31 Jan 2026 00:38:50 +0000
Message-ID: <483250.rc2748584574@nixpkgs.nixlore.dev>
In-Reply-To: <483250.patch.518c7e80aba3@nixpkgs.nixlore.dev>
References: <483250@nixpkgs.nixlore.dev> <483250.patch.518c7e80aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483250#discussion_r2748584574
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parseable/package.nix b/pkgs/by-name/pa/parseable/package.nix
> @@ -36,6 +36,11 @@ rustPlatform.buildRustPackage rec {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
>  
> +  # Disables tests that rely on hostnames.
> +  checkFlags = [

Builds fine on x86_64-linux without disabling the test.
```suggestion
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
```
