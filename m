From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkmate-server: init at 3.5.1
Date: Fri, 06 Mar 2026 19:06:52 +0000
Message-ID: <496025.r3905488558@nixpkgs.nixlore.dev>
In-Reply-To: <496025@nixpkgs.nixlore.dev>
References: <496025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496025#pullrequestreview-3905488558
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together! Checkmate looks like a useful monitoring tool, and the overall structure of the package + module + test is solid.

I dug into the upstream source to understand the environment variables, and found a couple of issues that need addressing before this can merge:

**`REFRESH_TOKEN_SECRET` doesn't exist upstream.** The module sets `REFRESH_TOKEN_SECRET = cfg.settings.tokenTTL` in the systemd environment, but the Checkmate server never reads this variable. It only appears once in the entire upstream repo — as a commented-out line in a Helm chart values file. The server's env validation (`server/src/validation/envValidation.ts`) doesn't include it, and `SettingsService` doesn't use it. This line should just be removed.

**`settings.port` is misleading.** The upstream server hardcodes port 52345 in `server/src/index.ts:53` — it's not configurable via an environment variable. The module's `port` option only affects the nginx `proxyPass` target URL, so if someone sets it to anything other than 52345, nginx will proxy to the wrong port and things will silently break. I'd suggest either removing the option and hardcoding 52345 in the nginx config, or at minimum documenting that it must match the upstream default.

**The test should exercise nginx.** Right now the test curls the backend directly on port 52345, but the module sets up nginx as a reverse proxy. It'd be good to also test a request through nginx to validate that the proxy config actually works.

A few smaller things I noticed while reading through:

- `mkEnableOption "Enable Checkmate."` produces "Whether to enable Enable Checkmate.." — should be something like `mkEnableOption "the Checkmate monitoring server"`
- `inherit (builtins) toString` is unnecessary since `toString` is already in scope
- `build-system` in `package.nix` is a Python/buildPythonPackage concept — `makeWrapper` should go in `nativeBuildInputs` instead
- The `package-lock.json` override and the `.toFixed()` source patch could use comments explaining why they're needed
