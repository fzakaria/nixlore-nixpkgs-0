From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_auth_openidc: init at 2.4.20.4
Date: Tue, 03 Nov 2026 00:15:31 +0000
Message-ID: <538500.rc4449339287@nixpkgs.nixlore.dev>
In-Reply-To: <538500.patch.04a26da09864@nixpkgs.nixlore.dev>
References: <538500@nixpkgs.nixlore.dev> <538500.patch.04a26da09864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538500#discussion_r4449339287
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pcre,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "mod_auth_openidc";
> +  version = "2.4.19.4";

Could this start at 2.4.20.4? It fixes [GHSA-98m5-m556-8684](https://github.com/OpenIDC/mod_auth_openidc/security/advisories/GHSA-98m5-m556-8684), an authentication bypass on sub-requests and internal redirects (all versions before 2.4.20.4), and [GHSA-j3g4-73w8-p842](https://github.com/OpenIDC/mod_auth_openidc/security/advisories/GHSA-j3g4-73w8-p842), command execution through provider metadata (2.4.16 to 2.4.20.3).
