From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.hass-scene_presets: init at 2.3.1
Date: Sat, 25 Oct 2025 04:59:45 +0000
Message-ID: <446956.rc2462562416@nixpkgs.nixlore.dev>
In-Reply-To: <446956.patch.482a6f91c9ca@nixpkgs.nixlore.dev>
References: <446956@nixpkgs.nixlore.dev> <446956.patch.482a6f91c9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446956#discussion_r2462562416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "hass-scene_presets";
> +    tag = "${version}";
> +    hash = "sha256-ESu7+65IeXYZLLqlkRlJA7+Ggo+X+YoWcpmMQiNzOTM=";
> +  };
> +
> +  patches = [
> +    ./disable-custom-presets.diff
> +  ];

```suggestion
  postInstall = ''
    mkdir -p "$out/custom_components/scene_presets/userdata/custom/assets"
  '';
```
