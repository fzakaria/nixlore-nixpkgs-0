From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-server: init at 3.5.1
Date: Sat, 07 Mar 2026 00:03:27 +0000
Message-ID: <496025.c4014871501@nixpkgs.nixlore.dev>
In-Reply-To: <496025@nixpkgs.nixlore.dev>
References: <496025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496025#issuecomment-4014871501
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for putting this together! Checkmate looks like a useful monitoring tool, and the overall structure of the package + module + test is solid.
> 
> I dug into the upstream source to understand the environment variables, and found a couple of issues that need addressing before this can merge:
> 
> **`REFRESH_TOKEN_SECRET` doesn't exist upstream.** [...] This line should just be removed.

removed. it was my mistake.

> **`settings.port` is misleading.** The upstream server hardcodes port 52345 in `server/src/index.ts:53` — it's not configurable via an environment variable. The module's `port` option only affects the nginx `proxyPass` target URL, so if someone sets it to anything other than 52345, nginx will proxy to the wrong port and things will silently break. I'd suggest either removing the option and hardcoding 52345 in the nginx config, or at minimum documenting that it must match the upstream default.

the issue is fixed. the support for a PORT env were removed by mistake. The upstream released new version (3.5.1) with appropriate fixes. 
 
> **The test should exercise nginx.** Right now the test curls the backend directly on port 52345, but the module sets up nginx as a reverse proxy. It'd be good to also test a request through nginx to validate that the proxy config actually works.

done. 

> A few smaller things I noticed while reading through:
> 
> * `mkEnableOption "Enable Checkmate."` produces "Whether to enable Enable Checkmate.." — should be something like `mkEnableOption "the Checkmate monitoring server"`

fixed. 

> * `build-system` in `package.nix` is a Python/buildPythonPackage concept — `makeWrapper` should go in `nativeBuildInputs` instead

fixed. 

> * The `package-lock.json` override and the `.toFixed()` source patch could use comments explaining why they're 
needed

* .toFixed() was a quick hack on version 3.5.0 - removed as currently not needed. 
* `package-lock.json` override -  commented. not all dependencies in the upstream version are resolved and due to this, not all modules are cached.
