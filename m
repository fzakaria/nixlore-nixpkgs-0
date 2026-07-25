From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sat, 25 Jul 2026 12:36:16 +0000
Message-ID: <535595.rc3650171423@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.3f015b912442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3650171423
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +          mkdir -p $(dirname ${cfg.keyFile})
> +          mkdir -p $(dirname ${cfg.certFile})
> +          openssl req -nodes -newkey rsa:4096 -keyout ${cfg.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.settings.auth.token.issuer}"
> +          openssl x509 -in /tmp/registry-auth.csr -out ${cfg.certFile} -req -signkey ${cfg.keyFile} -days 3650
> +          chown ${user}:${group} $(dirname ${cfg.keyFile})
> +          chown ${user}:${group} $(dirname ${cfg.certFile})
> +          chown ${user}:${group} ${cfg.keyFile}
> +          chown ${user}:${group} ${cfg.certFile}

These can be done in a single command:


```suggestion
          chown ${user}:${group} "$(dirname "${cfg.keyFile}")" "$(dirname "${cfg.certFile}")" "${cfg.keyFile}" "${cfg.certFile}"
```
