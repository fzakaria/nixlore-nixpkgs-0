From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {openonload,tcpdirect}: init at 9.0
Date: Mon, 29 Sep 2025 13:13:59 +0000
Message-ID: <443738.rc2387914776@nixpkgs.nixlore.dev>
In-Reply-To: <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
References: <443738@nixpkgs.nixlore.dev> <443738.patch.95c6ad063d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443738#discussion_r2387914776
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openonload/package.nix b/pkgs/by-name/op/openonload/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    # These scripts assume other binaries from this package are in PATH
> +    wrapProgram $out/bin/onload_tcpdump \
> +      --prefix PATH : $out/bin
> +    wrapProgram $out/bin/orm_webserver \
> +      --prefix PATH : $out/bin
> +
> +    cp -v $(find build/gnu_x86_64/tools -type f -executable -print | grep -v '/debug/' | grep -v '.so$') $out/bin

This is not obvious what this is for, a comment should added.

Also, the `grep`'s don't have any effect, this is the list of paths returned from the find:
```
./onload_remote_monitor/orm_json
./onload_mibdump/onload_mibdump
./ip/onload_tcpdump.bin
./ip/onload_stackdump
./ip/onload_fuser
./shrub_controller/shrub_controller
./cplane/onload_cp_server
./cplane/onload_cp_client
```

```suggestion
    cp -v $(find build/gnu_x86_64/tools -type f -executable -print) $out/bin
```
