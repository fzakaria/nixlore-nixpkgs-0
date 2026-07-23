From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonshine: init at 0.13.5
Date: Thu, 23 Jul 2026 20:17:50 +0000
Message-ID: <544596.rc3641115104@nixpkgs.nixlore.dev>
In-Reply-To: <544596.rc3638599566@nixpkgs.nixlore.dev>
References: <544596@nixpkgs.nixlore.dev> <544596.rc3638599566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544596#discussion_r3641115104
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    install -d "$out/share/vulkan/implicit_layer.d"
> +    substitute dist/VkLayer_moonshine_wsi.json \
> +      "$out/share/vulkan/implicit_layer.d/VkLayer_moonshine_wsi.json" \
> +      --replace-fail /usr/lib/moonshine/vulkan-layers/libmoonshine_wsi.so \
> +        "$out/lib/libmoonshine_wsi.so"
> +
> +    # udev rules for input
> +    install -Dm644 dist/60-moonshine.rules "$out/lib/udev/rules.d/60-moonshine.rules"

644 is read-write, not executable -- it's more commonly used throughout nixpkgs than 444 but no strong opinion on this. (I'm guessing it only matters if you copied files out of the nix store and tried to modify them?)

Do you prefer if I change it?
