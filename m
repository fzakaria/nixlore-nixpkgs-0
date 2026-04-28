From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Tue, 28 Apr 2026 02:30:23 +0000
Message-ID: <511890.rc3151229927@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc3146261802@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc3146261802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r3151229927
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -146,14 +151,19 @@ buildNpmPackage {
> [...]
>      '';
>    };
>  
> -  npmDepsHash = "sha256-d/2JKGdC/tgDOo4Qr/0g83lh5gW6Varr0vkZUZe+WTA=";
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +

What's the problem exactly?
Trying myself there seems to be some packages not fetched properly by the fetcher because of missing resolved field?
```
cryptpad> warning: 316 out of 483 packages (65.4%) are missing 'resolved' URLs and will not be cached.
cryptpad> warning: Packages without 'resolved' URLs:
cryptpad> warning:   - defined
cryptpad> warning:   - depd
cryptpad> warning:   - progress
cryptpad> warning:   - table
cryptpad> warning:   - mdn-data
cryptpad> warning:   - lodash.includes
cryptpad> warning:   - require-from-string
cryptpad> warning:   - error-ex
cryptpad> warning:   - resolve
cryptpad> warning:   - side-channel
cryptpad> warning:   ... and 306 more
cryptpad> warning: More than 50% of packages are missing 'resolved' URLs. This may indicate an issue with the lockfile.
cryptpad> warning: This is a known issue with some npm versions. See: https://github.com/npm/cli/issues/6301
cryptpad> warning: Consider regenerating upstream's lockfile with: npm install --package-lock-only (sending an upstream PR is best)
...
cryptpad> npm error code ENOTCACHED
cryptpad> npm error request to https://registry.npmjs.org/yallist failed: cache mode is 'only-if-cached' but no cached response is available.
cryptpad> npm error A complete log of this run can be found in: /build/cache/_logs/2026-04-28T02_19_59_891Z-debug-0.log
cryptpad> 
cryptpad> ERROR: npm failed to install dependencies
cryptpad> 
cryptpad> Here are a few things you can try, depending on the error:
cryptpad> 1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
cryptpad> 2. Set `makeCacheWritable = true`
cryptpad>   Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
cryptpad> 3. Set `npmFlags = [ "--legacy-peer-deps" ]`
```

If so then yes, as the message suggests a PR to cryptpad (their staging branch) would likely be better -- then we don't necessarily need to wait for the next version if you want to update quickly, we can pull in the handful of commits touching package-lock.json with fetchpatch.
