From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:26:04 +0000
Message-ID: <504271.rc3086399028@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086399028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    # Upstream supports runtime selection between Frida 17 and 16 depending on target compatibility.
> +    cp ${fridaNodePrebuilds}/frida/build/frida_binding.node node_modules/frida/build/frida_binding.node
> +    cp ${fridaNodePrebuilds}/frida16/build/frida_binding.node node_modules/frida16/build/frida_binding.node
> +
> +    pushd node_modules/better-sqlite3
> +    npm run build-release --offline --nodedir="${nodeSources}"
> +    rm -rf build/Release/{.deps,obj,obj.target,sqlite3.a,test_extension.node}
> +    find build -type f -exec ${lib.getExe removeReferencesTo} -t "${nodeSources}" {} \;

```suggestion
    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;
```
