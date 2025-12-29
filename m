From: "Jeansidharta" <Jeansidharta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 29 Dec 2025 23:01:47 +0000
Message-ID: <454600.rc2651911095@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2651911095
X-GitHub-Login: Jeansidharta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,126 @@
> [...]
> +          sh = lib.getExe' pkgs.bash "sh";
> +          cat = lib.getExe' pkgs.coreutils "cat";
> +          echo = lib.getExe' pkgs.coreutils "echo";
> +          rm = lib.getExe' pkgs.coreutils "rm";
> +          keyLine = ''${echo} -en "\nkey: " && ${cat} ${cfg.node.key}'';
> +        in
> +        {
> +          RuntimeDirectory = "nylon-wg";

Hi. There seems to be a mistake here. The script saves the generated node configuration in a `node.yaml` file as a relative path. This makes it so the file is save at the filesystem's root (`/node.yaml`). To fix this, setting the `WorkingDirectory` fixes this. It's also a good idea so se the `RuntimeDirectoryMode` to a less permissive mode so the secret key is not visible to everyone.

```suggestion
          RuntimeDirectory = "nylon-wg";
          RuntimeDirectoryMode = "0770";
          WorkingDirectory = "/run/nylon-wg";
```

I noticed this while using it on my system. Thank you again for making the base module.
