From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:23:33 +0000
Message-ID: <504271.rc3086385952@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086385952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p node_modules/frida/build node_modules/frida16/build
> +
> +    # Upstream supports runtime selection between Frida 17 and 16 depending on target compatibility.
> +    cp ${fridaNodePrebuilds}/frida/build/frida_binding.node node_modules/frida/build/frida_binding.node
> +    cp ${fridaNodePrebuilds}/frida16/build/frida_binding.node node_modules/frida16/build/frida_binding.node

```suggestion
    cp ${frida-node-prebuilds}/frida/build/frida_binding.node node_modules/frida/build/frida_binding.node
    cp ${frida-node-prebuilds}/frida16/build/frida_binding.node node_modules/frida16/build/frida_binding.node
```
