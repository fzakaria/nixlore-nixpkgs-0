From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Fri, 14 Aug 2026 08:06:58 +0000
Message-ID: <549846.rc3782108074@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.6ca8e3c272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3782108074
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,177 @@
> [...]
> +        Empty files are created if they are missing. To manage them declaratively instead, symlink them into place:
> +
> +        ```nix
> +        systemd.tmpfiles.rules = [
> +          "L+ /var/lib/libreqos/network.json - - - - ''${./network.json}"
> +          "L+ /var/lib/libreqos/ShapedDevices.csv - - - - ''${./ShapedDevices.csv}"
> +        ];
> +        ```

Do you think it makes sense to turn this into an option for  the sake of user convenience?

For example:

```nix
  runtimeFiles = [
    ./network.json
    ./ShapedDevices.csv
  ];
```

and internally we'd symlink each one to `/var/lib/libreqos`.
