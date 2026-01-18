From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 17:24:44 +0000
Message-ID: <478977.rc2702584702@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702584702
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    sed -i 's/KillMode=none/KillMode=mixed/g' init.d/systemd/zapret2.service
> +
> +    # Prepare user exclude files
> +    cp ipset/zapret-hosts-user-exclude.txt.default ipset/zapret-hosts-user-exclude.txt
> +
> +    # Help Makefile find luajit
> +    sed -i 's|lua5.1|luajit-5.1|g' nfq2/Makefile || true
> +    sed -i 's|LUA_PC_NAME := lua|LUA_PC_NAME := luajit|g' nfq2/Makefile || true

Use `substituteInPlace` instead, e.g. like this:

```
substituteInPlace nfq2/Makefile \
  --replace-fail "lua5.1" "luajit-5.1" \
  --replace-fail "LUA_PC_NAME := lua" "LUA_PC_NAME := luajit"
```

And I feel like for the user excludes its best to handle it in a NixOS module, unless I'm misunderstanding it?
