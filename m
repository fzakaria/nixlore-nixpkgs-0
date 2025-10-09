From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Thu, 09 Oct 2025 04:07:05 +0000
Message-ID: <448955.rc2415515856@nixpkgs.nixlore.dev>
In-Reply-To: <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2415515856
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
> @@ -112,23 +112,25 @@ import ./make-test-python.nix (
> [...]
> -            config_file_version = 2
> -            services = nss, pam, sudo
> -            domains = ${dbDomain}
> +          settings = {
> +            sssd = {
> +              config_file_version = 2;
> +              services = "nss, pam, sudo";
> +              domains = "${dbDomain}";

Some of these are now unnecessarily interpolated

```suggestion
              domains = dbDomain;
```
