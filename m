From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Wed, 28 Oct 2026 10:04:51 +0000
Message-ID: <577983.rc4399236898@nixpkgs.nixlore.dev>
In-Reply-To: <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.patch.7bee82553d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4399236898
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    rm -r $out/lib/maintainerr/node_modules/{node-gyp,.bin/node-gyp}
> +    find $out/lib/maintainerr/node_modules \( \
> +      -name config.gypi \
> +      -o -name .deps \
> +      -o -name obj.target \
> +      -o -name '*Makefile' \
> +      -o -name '*.target.mk' \
> +    \) -prune -exec rm -r {} +

 better-sqlite3 build leftovers are still in the output:
```
      -o -name '*.a' \
      -o -name obj \
    \) -prune -exec rm -r {} +
    rm -r $out/lib/maintainerr/node_modules/better-sqlite3/{deps,build/deps,build/Release/test_extension.node}
```
