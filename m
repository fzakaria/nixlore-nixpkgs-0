From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Thu, 10 Dec 2026 01:22:31 +0000
Message-ID: <550095.rc4866178990@nixpkgs.nixlore.dev>
In-Reply-To: <550095.rc4861751543@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.rc4861751543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4866178990
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix b/pkgs/by-name/co/comfyui/custom-nodes/comfyui-crystools/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace web/styles.js \
> +      --replace-fail 'extensions/comfyui-crystools/monitor.css' 'extensions/ComfyUI-Crystools/monitor.css'
> +    substituteInPlace web/monitor.css \
> +      --replace-fail '.comfyui-menu #crystools-monitors-root {' '#crystools-monitors-root {'
> +    substituteInPlace web/monitorUI.js \
> +      --replace-fail '.comfyui-menu #crystools-monitors-root .crystools-monitor .crystools-content' '#crystools-monitors-root .crystools-monitor .crystools-content'
> +  '';

Thanks. The fix is on upstream main but not in a tagged release yet, so I
changed the package to fetch the relevant upstream commits instead of carrying
a hand-written `postPatch`.
