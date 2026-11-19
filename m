From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolvconf: check if posix acl is supported or fallback
Date: Thu, 19 Nov 2026 03:39:56 +0000
Message-ID: <586540.rc4624032424@nixpkgs.nixlore.dev>
In-Reply-To: <586540.patch.f6ea4c18a9fc@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev> <586540.patch.f6ea4c18a9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540#discussion_r4624032424
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
> @@ -200,10 +200,16 @@ in
> [...]
> +          if ${lib.getExe' pkgs.acl "setfacl"} -R -m group:resolvconf:rwx /run/resolvconf 2>/dev/null; then
> +            ${lib.getExe' pkgs.acl "setfacl"} -R \
> +              -m group:resolvconf:rwx \
> +              -m default:group:resolvconf:rwx \
> +              /run/resolvconf
> +          else
> +            chmod 775 /run/resolvconf
> +          fi

Do you need to run `${lib.getExe' pkgs.acl "setfacl"}` twice? Can't you just try it, and if it fails then `chmod 775 /run/resolvconf`? Like:
```
if ! ${lib.getExe' pkgs.acl "setfacl"} -R \
    -m group:resolvconf:rwx \
    -m default:group:resolvconf:rwx \
    /run/resolvconf
else
  chmod 775 /run/resolvconf
fi
```
