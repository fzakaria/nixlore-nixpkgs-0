From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Tue, 28 Jul 2026 11:55:05 +0000
Message-ID: <535595.rc3665270742@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.82500abba942@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.82500abba942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3665270742
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
> @@ -576,73 +576,6 @@ in
> [...]
> -          defaultText = literalExpression "config.${opt.registry.enable}";
> -          description = "If GitLab container registry should be enabled by default for projects.";
> -        };
> -        issuer = mkOption {
> -          type = types.str;
> -          default = "gitlab-issuer";
> -          description = "GitLab container registry issuer.";
> -        };

Maybe add a `mkRenamedOptionModule` for this?

```nix
{
  imports = [
    (lib.mkRenamedOptionModule
      [ "services" "gitlab" "registry" "issuer" ]
      [ "services" "gitlab" "registry" "settings" "auth" "token" "issuer" ]
    )
  ];
}
```
