From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Fri, 07 Nov 2025 18:27:52 +0000
Message-ID: <458241.rc2504923870@nixpkgs.nixlore.dev>
In-Reply-To: <458241.patch.1bc6ed0dc269@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.patch.1bc6ed0dc269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2504923870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -1,29 +1,31 @@
> [...]
>    writableTmpDirAsHomeHook,
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  customPython = python.override {
> +    packageOverrides = self: super: {
> +      websockets = super.websockets.overridePythonAttrs (old: rec {

```suggestion
  websockets = super.websockets.overridePythonAttrs (old: rec {
```

Doing this in python*Packages is not allowed. Only applications outside of pythonPackages can do that.
