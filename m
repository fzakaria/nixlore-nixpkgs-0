From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Thu, 09 Oct 2025 04:07:40 +0000
Message-ID: <448955.rc2415516368@nixpkgs.nixlore.dev>
In-Reply-To: <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2415516368
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
> @@ -112,23 +112,25 @@ import ./make-test-python.nix (
> [...]
> -          '';
> +            "domain/${dbDomain}" = {
> +              auth_provider = "ldap";
> +              id_provider = "ldap";
> +              ldap_uri = "ldaps://127.0.0.1:636";
> +              ldap_tls_reqcert = "allow";
> +              ldap_tls_cacert = "/etc/cert.pem";
> +              ldap_search_base = "${dbSuffix}";

```suggestion
              ldap_search_base = dbSuffix;
```
