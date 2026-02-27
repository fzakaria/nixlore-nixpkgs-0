From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ldap3: add optional support for GSSAPI
Date: Fri, 27 Feb 2026 03:32:52 +0000
Message-ID: <489070.rc2862324486@nixpkgs.nixlore.dev>
In-Reply-To: <489070.patch.a0cf82c61761@nixpkgs.nixlore.dev>
References: <489070@nixpkgs.nixlore.dev> <489070.patch.a0cf82c61761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489070#discussion_r2862324486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ldap3/default.nix b/pkgs/development/python-modules/ldap3/default.nix
> @@ -41,6 +43,8 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  propagatedBuildInputs = [ ] ++ lib.optional withGssapi gssapi;
> +
>    dependencies = [ pyasn1 ];

```suggestion
  dependencies = [ pyasn1 ] ++ lib.optional withGssapi gssapi;
```
