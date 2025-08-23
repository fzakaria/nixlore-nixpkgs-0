From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 15:21:45 +0000
Message-ID: <436160.rc2296143972@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296143972
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    ];
> +
> +    buildInputs = [
> +      gtk4
> +      glib
> +      networkmanager
> +      pythonEnv
> +    ];

```suggestion
    buildInputs = [
      gtk4
      glib
    ];
```

I don't think `networkmanager` and `pythonEnv` are used in `buildInputs`. Please check.

You probably need to patch the path of `nmcli` the actual CLI into `nmcli` the python package, as per previously mentioned rule:

> * Non-python runtime dependencies should be added via explicit wrapping or
  patching (using e.g. `substituteInPlace`), rather than through propagation via
  `dependencies`/`propagatedBuildInputs`, to reduce clutter in `$PATH`.
