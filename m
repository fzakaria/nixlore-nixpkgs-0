From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 02:19:03 +0000
Message-ID: <566282.rc4089149638@nixpkgs.nixlore.dev>
In-Reply-To: <566282.patch.b5a1dfa65f4a@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.patch.b5a1dfa65f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4089149638
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
> @@ -63,7 +61,7 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "mailsuite" ];
>  
> -  nativeCheckInputs = [
> +  nativeCheckInputs = finalAttrs.passthru.optional-dependencies.all ++ [

I'm not sure this will work. `passthru` is intended to not affect the derivation in any way, but I'm unfamiliar with the python ecosystem, so if this is indeed correct, please mark this as resolved.
