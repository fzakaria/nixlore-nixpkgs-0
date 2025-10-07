From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqutil: 0.0.6 -> 0.0.7
Date: Tue, 07 Oct 2025 19:24:43 +0000
Message-ID: <449500.rc2411667648@nixpkgs.nixlore.dev>
In-Reply-To: <449500.rc2411383082@nixpkgs.nixlore.dev>
References: <449500@nixpkgs.nixlore.dev> <449500.rc2411383082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449500#discussion_r2411667648
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
> @@ -25,14 +30,23 @@ mkCoqDerivation {
> [...]
> +  release."0.0.7".sha256 = "sha256-A5QDQscZ9BUxxcGTI2RDYOKTZoCYexJQuGNl9i+Wt/g=";
>    release."0.0.6".sha256 = "sha256-c/ddrj0ahuaj9Zu7YBqK7Q0ur+LK7Fgaa//nxQpQcm4=";
>    release."0.0.5".sha256 = "sha256-vkZIAAr82GNuCGlCVRgSCj/nqIdD8FITBiX1a8fybqw=";
>  
>    nativeBuildInputs = [ findutils ];
>  
> +  propagatedBuildInputs = [ ];
> +

I have this because https://github.com/NixOS/nixpkgs/pull/449500/files#diff-cf8c421e0b1cc3acb99bb5c23ed99ebd77456858447dfa01958c07669ad0f495R51 will complain the the definition before override don't have `propagatedBuildInputs`

We can either keep `propagatedBuildInputs = [ ];` in the definition before override just for the sake of having the attribute, or do a check down in the override like `propagatedBuildInputs = if o ? propagatedBuildInputs then o.propagatedBuildInputs else [ ] ++ [ stdlib ];`

I prefer the former so that's why we have an empty `propagatedBuildInputs`
