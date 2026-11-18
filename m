From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.10.2 -> 2026.11.0
Date: Wed, 18 Nov 2026 21:09:09 +0000
Message-ID: <590030.rc4620890565@nixpkgs.nixlore.dev>
In-Reply-To: <590030@nixpkgs.nixlore.dev>
References: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030#discussion_r4620890565
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paho-mqtt/2.nix b/pkgs/development/python-modules/paho-mqtt/2.nix
> @@ -0,0 +1,57 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    export PYTHONPATH=$PWD:$PYTHONPATH
> +    patchShebangs tests/ssl/gen.sh
> +    ln -s ${testing} paho.mqtt.testing
> +  '';
> +
> +  pythonImportsCheck = [ "paho.mqtt" ];
> +

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
```
