From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream/buildstream-plugins: ignore Git tags containing `dev` substring
Date: Thu, 05 Mar 2026 00:29:52 +0000
Message-ID: <493485.rc2886871931@nixpkgs.nixlore.dev>
In-Reply-To: <493485.patch.f8a58eb351b3@nixpkgs.nixlore.dev>
References: <493485@nixpkgs.nixlore.dev> <493485.patch.f8a58eb351b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493485#discussion_r2886871931
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -29,6 +30,10 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "buildstream_plugins" ];
>  
> +  passthru.updateScript = gitUpdater {
> +    ignoredVersions = "*dev*";

`ignoredVersions` uses perl-like regexes (so `.*dev.*` would be needed), but it will match substrings normally, so just do that.

```suggestion
    ignoredVersions = "dev";
```
