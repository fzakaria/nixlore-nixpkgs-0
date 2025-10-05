From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.5.0 -> 2025.9.0
Date: Sun, 05 Oct 2025 04:23:53 +0000
Message-ID: <448577.rc2404267452@nixpkgs.nixlore.dev>
In-Reply-To: <448577.rc2404115836@nixpkgs.nixlore.dev>
References: <448577@nixpkgs.nixlore.dev> <448577.rc2404115836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448577#discussion_r2404267452
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/fix-lockfile.patch b/pkgs/by-name/bi/bitwarden-cli/fix-lockfile.patch

```
11 silly logfile done cleaning log files
12 silly packumentCache heap:4345298944 maxSize:1086324736 maxEntrySize:543162368
13 http fetch GET https://registry.npmjs.org/npm  attempt 1 failed with ENOTFOUND
14 silly idealTree buildDeps
15 silly fetch manifest open@10.1.2
16 silly packumentCache full:https://registry.npmjs.org/open  cache-miss
17 silly placeDep apps/cli open@ REPLACE for: @bitwarden/cli@2025.9.0 want: 10.1.2
18 verbose stack Error: request to https://registry.npmjs.org/open  failed: cache mode is 'only-if-cached' but no cached response is available.
```

After see log before, I manually delete the `apps/cli/node_modules/open` dependency in `package-lock.json`. And then run `npm install`.
