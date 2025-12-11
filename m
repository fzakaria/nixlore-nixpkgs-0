From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Thu, 11 Dec 2025 10:06:44 +0000
Message-ID: <469709.rc2609971236@nixpkgs.nixlore.dev>
In-Reply-To: <469709.patch.2af4e3982a10@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.patch.2af4e3982a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2609971236
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -63,6 +64,25 @@ def _validate_opts(opts: list[str], ask_sudo_password: bool | None) -> None:
> [...]
> +            if len(host_split) > 1:
> +              host = host_split[0] + "@" + host_fixed
> +            else:
> +              host = host_fixed
> +        except AddressValueError:
> +            host = self.host
> +
> +        return host

```suggestion
            if len(host_split) > 1:
              return host_split[0] + "@" + host_fixed
            else:
              return host_fixed
        except AddressValueError:
            return self.host
```
