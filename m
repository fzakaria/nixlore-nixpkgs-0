From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 21:50:21 +0000
Message-ID: <517473.rc3255542830@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251838336@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251838336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3255542830
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -27,30 +27,35 @@
> [...]
> -          pname = "fido2";
> -          version = "1.2.0";
> -          hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
> +    packageOverrides =
> +      if pythonPackageOverrides != null then
> +        pythonPackageOverrides
> +      else
> +        final: prev: {

Went with this;

```nix
  extraPythonPackageOverrides ? (_: _: { })
}:
...
packageOverrides = lib.composeManyExtensions [
      defaultPythonPackageOverrides # The preexisting ones
      extraPythonPackageOverrides
];
```

If a user *does* want to remove an override, I suppose they can just do `_: _: { fido2 = python3Packages.fido2; }` (losing transitive overrides)
