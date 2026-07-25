From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sat, 25 Jul 2026 12:39:53 +0000
Message-ID: <535595.rc3650175422@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.82500abba942@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.82500abba942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3650175422
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/default.md b/nixos/modules/services/misc/gitlab/default.md
> @@ -124,6 +124,20 @@ A list of all available rake tasks can be obtained by running:
> [...]
> +With the NixOS module, please run the following steps for the three-step import:
> +
> +* `systemctl stop gitlab-container-registry`
> +* `sudo -u gitlab-container-registry database import --step-one --log-to-stdout /etc/gitlab-container-registry-config.json`
> +* `sudo -u gitlab-container-registry database import --step-two --log-to-stdout /etc/gitlab-container-registry-config.json`
> +* `sudo -u gitlab-container-registry database import --step-three --log-to-stdout /etc/gitlab-container-registry-config.json`
> +
> +Please make sure that `services.gitlab.registry.settings.database.enabled` is `true` or `prefer` before restarting the

It's probably worth making the raw values explicit:

```suggestion
Please make sure that `services.gitlab.registry.settings.database.enabled` is `true` or `"prefer"` before restarting the
```
