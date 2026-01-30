From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Fri, 30 Jan 2026 14:59:45 +0000
Message-ID: <484635.rc2746693383@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2737814360@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2737814360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2746693383
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -444,6 +444,12 @@ in
>      '';
>    };
>  
> +  lua-resty-hmac-ffi = prev.lua-resty-hmac-ffi.overrideAttrs {
> +    postConfigure = ''
> +      rockspecFilename=rockspec/''${rockspecFilename}

I get the following error without the override:

Console
```console
λ ./result/bin/luarocks-packages-updater add lua-resty-hmac-ffi
$ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:jkeys089/lua-resty-hmac/0.06-1
can't find suitable rockspec for 'lua-resty-hmac-ffi'

Error: No results matching query were found for Lua 5.2.
Command '['luarocks', 'nix', 'lua-resty-hmac-ffi']' returned non-zero exit status 1., Retrying in 3 seconds...
can't find suitable rockspec for 'lua-resty-hmac-ffi'

Error: No results matching query were found for Lua 5.2.
Command '['luarocks', 'nix', 'lua-resty-hmac-ffi']' returned non-zero exit status 1., Retrying in 6 seconds...
can't find suitable rockspec for 'lua-resty-hmac-ffi'

Error: No results matching query were found for Lua 5.2.
ERROR: Failed to generate nix expression for lua-resty-hmac-ffi: Command '['luarocks', 'nix', 'lua-resty-hmac-ffi']' returned non-zero exit status 1.
ERROR: Update failed for lua-resty-hmac-ffi and no existing version found. Error: Command '['luarocks', 'nix', 'lua-resty-hmac-ffi']' returned non-zero exit status 1.
ERROR: Update failed for lua-resty-hmac-ffi and no existing version found. Error: Command '['luarocks', 'nix', 'lua-resty-hmac-ffi']' returned non-zero exit status 1.
updated pkgs/development/lua-modules/generated-packages.nix
error: experimental Nix feature 'nix-command' is disabled; add '--extra-experimental-features nix-command' to enable it
Traceback (most recent call last):
  File "/nix/store/kxplb773sj7igsvw9pknm1ac69di6yr0-luarocks-packages-updater-0.0.1/bin/.luarocks-packages-updater-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/kxplb773sj7igsvw9pknm1ac69di6yr0-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 434, in main
    editor.run()
    ~~~~~~~~~~^^
  File "/nix/store/1cc6iqdhciijr080w3s2pjagzl0gpsia-python3.13-nixpkgs-plugin-update-0.1.0/lib/python3.13/site-packages/nixpkgs_plugin_update/__init__.py", line 966, in run
    getattr(self, command)(args)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/kxplb773sj7igsvw9pknm1ac69di6yr0-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 250, in add
    redirects, updated_plugins = update()
                                 ~~~~~~^^
  File "/nix/store/kxplb773sj7igsvw9pknm1ac69di6yr0-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 329, in update
    self.generate_nix(successful_results, output_file)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kxplb773sj7igsvw9pknm1ac69di6yr0-luarocks-packages-updater-0.0.1/lib/python3.13/site-packages/updater.py", line 165, in generate_nix
    subprocess.run(["nix", "fmt", outfilename], check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', 'fmt', 'pkgs/development/lua-modules/generated-packages.nix']' returned non-zero exit status 1.
```
`result` here is the output of `nix-build -A luarocks-packages-updater`
