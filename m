From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Fri, 08 May 2026 01:03:06 +0000
Message-ID: <517777.rc3205598372@nixpkgs.nixlore.dev>
In-Reply-To: <517777.patch.13759bea6c03@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev> <517777.patch.13759bea6c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#discussion_r3205598372
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -256,15 +260,35 @@ in
> [...]
> +          "f /run/gdm-${toString i}/.config/environment.d/10-dconf.conf 0644 gdm-greeter-${toString i} gdm - DCONF_PROFILE=gdm"
> +        ])
> +        [
> +          1
> +          2
> +          3
> +          4
> +        ]

Maybe simpler
```suggestion
lib.concatMap
  (i: [
    "d /run/gdm${lib.optionalString (i != null) "-${toString i}"}/.config 0700 gdm-greeter${lib.optionalString (i != null) "-${toString i}"} gdm"
    "d /run/gdm${lib.optionalString (i != null) "-${toString i}"}/.config/environment.d 0700 gdm-greeter${lib.optionalString (i != null) "-${toString i}"} gdm"
    "f /run/gdm${lib.optionalString (i != null) "-${toString i}"}/.config/environment.d/10-dconf.conf 0644 gdm-greeter${lib.optionalString (i != null) "-${toString i}"} gdm - DCONF_PROFILE=gdm"
  ])
  [ null 1 2 3 4 ]
```

Or more advanced
```suggestion
let
  mkGdmTmpfiles = i:
    let
      suffix = lib.optionalString (i != null) "-${toString i}";
      dir = "/run/gdm${suffix}";
      user = "gdm-greeter${suffix}";
    in [
      "d ${dir}/.config 0700 ${user} gdm"
      "d ${dir}/.config/environment.d 0700 ${user} gdm"
      "f ${dir}/.config/environment.d/10-dconf.conf 0644 ${user} gdm - DCONF_PROFILE=gdm"
    ];
in
lib.concatMap mkGdmTmpfiles ([ null ] ++ lib.range 1 4)
```
