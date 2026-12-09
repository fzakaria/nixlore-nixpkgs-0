From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:41:55 +0000
Message-ID: <550095.rc4861754725@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.e8631982c662@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.e8631982c662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861754725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184155.I7-JsFbTplb_ACwNjkQTf55QJVS5XUY4-ljf0fHQ9fA@z>

> diff --git a/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --replace-fail 'extensions/comfyui-crystools/monitor.css' 'extensions/ComfyUI-Crystools/monitor.css'
> +    substituteInPlace web/monitor.css \
> +      --replace-fail '.comfyui-menu #crystools-monitors-root {' '#crystools-monitors-root {'
> +    substituteInPlace web/monitorUI.js \
> +      --replace-fail '.comfyui-menu #crystools-monitors-root .crystools-monitor .crystools-content' '#crystools-monitors-root .crystools-monitor .crystools-content'
> +  '';
> +
> +  # torch, numpy, Pillow and psutil are already part of ComfyUI's environment.

We should add it anyhow, as otherwise any dependency change might break things.
