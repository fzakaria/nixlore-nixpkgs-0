From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] parsedmarc: Update, unbreak and switch to OpenSearch
Date: Thu, 24 Sep 2026 09:52:31 +0000
Message-ID: <566282.rc4092232400@nixpkgs.nixlore.dev>
In-Reply-To: <566282.rc4089149638@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev> <566282.rc4089149638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282#discussion_r4092232400
X-GitHub-Login: talyz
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

Well, it works, but I don't know for sure whether it's the correct way to do it. The alternative would be to just list the dependencies again or in a let, I suppose. Not sure if it makes any difference other than style and preference.
