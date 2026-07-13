From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Mon, 13 Jul 2026 12:30:40 +0000
Message-ID: <535595.rc3570625150@nixpkgs.nixlore.dev>
In-Reply-To: <535595.patch.922b7f2537b4@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.patch.922b7f2537b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3570625150
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -576,73 +576,6 @@ in
> [...]
> -          defaultText = literalExpression "config.services.gitlab.host";
> -          description = "GitLab container registry host name.";
> -        };
> -        port = mkOption {
> -          type = types.port;
> -          default = 4567;
> -          description = "GitLab container registry port.";
> -        };

Let's add a `mkRemovedOptionModule` for this.

```nix
{
  imports = [
    (mkRemovedOptionModule [
      "services"
      "gitlab"
      "registry"
      "port"
    ] "Use `services.gitlab.registry.settings.http.addr` instead.")
  ];
}
