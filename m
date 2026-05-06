From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:29:21 +0000
Message-ID: <507477.rc3198117155@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198117155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,122 @@
> [...]
> +    # The bundled Go binaries (wstunnel, amneziawg, ctrld) cannot be patched
> +    # by autoPatchelf without crashing, so they retain their original
> +    # /lib64/ld-linux-x86-64.so.2 interpreter. nix-ld provides this path.
> +    programs.nix-ld.enable = true;
> +
> +    # The GUI and CLI need cap_setgid to switch to the windscribe group for
> +    # helper socket access. security.wrappers creates setcap copies in
> +    # /run/wrappers/bin/ which is early in PATH and takes precedence.

```suggestion
    # The GUI and CLI need cap_setgid to switch to the windscribe group for helper socket access.
```
