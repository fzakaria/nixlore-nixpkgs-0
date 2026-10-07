From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 07 Oct 2026 03:21:00 +0000
Message-ID: <563730.rc4202733928@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4174297604@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4174297604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4202733928
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  zigDeps = zig.fetchDeps {
> +    inherit (finalAttrs) src pname version;
> +    hash = "sha256-nePZDV4TnFdI20cvhmyRoNi4OG33f+bvRPOE1xbrG4E=";
> +  };
> +
> +  zigBuildFlags = [
> +    "-Dnotify=${boolToString withNotify}"
> +    "-Dstrip=${boolToString withStripDebug}"

@Sivecano Ah, that should be no big drama then-- I'll just move the `dbus` package into the optional packages that get activated with `withNotify`

``` nix
  buildInputs = [
    libxkbcommon
    wayland
    wayland-scanner
    river
    wayland-protocols
    river-channel
  ]
  ++ optionals withNotify [
    dbus
  ];
```

And to be sure, are there any other hard deps on dbus outside of the libdbus-1 bindings? if so, we'll just have to ship rhine with dbus and notifications activated by default, as I don't think we can strip dbus down to individual libs.
