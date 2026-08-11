From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitolite: add declarative configuration support
Date: Tue, 11 Aug 2026 06:55:26 +0000
Message-ID: <522345.rc3755849865@nixpkgs.nixlore.dev>
In-Reply-To: <522345.patch.371d9a3670c6@nixpkgs.nixlore.dev>
References: <522345@nixpkgs.nixlore.dev> <522345.patch.371d9a3670c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522345#discussion_r3755849865
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -118,19 +124,293 @@ in
> [...]
> +            "@all-repos"  = [ "@oss-repos" "@internal" ];
> +            "@wild"       = [ "a..*" ];
> +          }
> +        '';
> +        description = ''
> +          Group definitions for the Gitolite configuration.
> +          Each attribute name is the group name (including the
> +          `@` prefix) and the value is a list of members.

Would it make sense to omit the `@` prefix (or make it optional) so names don't have to be quoted in most cases? E.g.:

```nix
services.gitolite.groups.interns = [ "alice" "bob" ];
```
