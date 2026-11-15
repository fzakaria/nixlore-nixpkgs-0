From: "dantleech" <dantleech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pihole-ftl: fix systemd.enableStrictShellChecks, fix block list setup, fix /api/padd?full=true endpoint returning an error
Date: Sun, 15 Nov 2026 13:40:51 +0000
Message-ID: <518878.rc4578616846@nixpkgs.nixlore.dev>
In-Reply-To: <518878.rc4578547932@nixpkgs.nixlore.dev>
References: <518878@nixpkgs.nixlore.dev> <518878.rc4578547932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518878#discussion_r4578616846
X-GitHub-Login: dantleech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -491,11 +491,18 @@ in
> [...]
> +        source = settingsFile;
> +        user = cfg.user;
> +        group = cfg.group;
> +        mode = "400";
> +      };
> +
> +      "pihole/versions".text = ''
> +        CORE_VERSION=${cfg.piholePackage.src.src.tag}

~for context this worked in stable, but in unstable~:

```
 error: attribute 'src' missing
       at /nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-source/nixos/modules/services/networking/pihole-ftl.nix:510:24:
          509|       "pihole/versions".text = ''
          510|         CORE_VERSION=${cfg.piholePackage.src.src.tag}
             |                        ^
          511|         FTL_VERSION=${cfg.package.src.tag}
       Did you mean url?
```

the fix might be to update this to reference `src.tag`?
