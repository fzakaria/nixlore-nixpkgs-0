From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-ldap: fix build failure `aarch64-darwin`; python3Packages.ldappool: fix build on aarch64-darwin
Date: Fri, 23 Oct 2026 19:32:05 +0000
Message-ID: <577659.rc4363487083@nixpkgs.nixlore.dev>
In-Reply-To: <577659.patch.cd236a6eb517@nixpkgs.nixlore.dev>
References: <577659@nixpkgs.nixlore.dev> <577659.patch.cd236a6eb517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577659#discussion_r4363487083
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -71,7 +72,12 @@ buildPythonPackage (finalAttrs: {
>      downloadPage = "https://github.com/python-ldap/python-ldap";
>      homepage = "https://www.python-ldap.org/";
>      changelog = "https://github.com/python-ldap/python-ldap/releases/tag/${finalAttrs.src.tag}";
> -    license = lib.licenses.psfl;
> -    maintainers = [ ];
> +    license = lib.licenses.OR [

This should be AND, the code is licensed under both licenses, not either of them (up to the user's choice).
