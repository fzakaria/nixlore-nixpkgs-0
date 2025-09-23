From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-audit: override cyclonedx-python-lib
Date: Tue, 23 Sep 2025 12:58:40 +0000
Message-ID: <445524.rc2372247192@nixpkgs.nixlore.dev>
In-Reply-To: <445524.patch.159f75fe6d82@nixpkgs.nixlore.dev>
References: <445524@nixpkgs.nixlore.dev> <445524.patch.159f75fe6d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445524#discussion_r2372247192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pip-audit/package.nix b/pkgs/by-name/pi/pip-audit/package.nix
> @@ -4,7 +4,25 @@
> [...]
> 
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +
> +      # Requires cyclonedx-python-lib <10.0.0
> +      cyclonedx-python-lib = super.cyclonedx-python-lib.overridePythonAttrs (oldAttrs: rec {

```suggestion
      cyclonedx-python-lib = super.cyclonedx-python-lib.overridePythonAttrs rec {
```
