From: "neila-a" <neila-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xmcl: init at 0.59.1
Date: Mon, 06 Jul 2026 12:46:02 +0000
Message-ID: <537020.c4892942041@nixpkgs.nixlore.dev>
In-Reply-To: <537020@nixpkgs.nixlore.dev>
References: <537020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537020#issuecomment-4892942041
X-GitHub-Login: neila-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > However, I encountered issues with jq when fetchPnpmDeps, so I still used the method of building from the already built binary.
> 
> If it's possible to build a package from source, we should. What issues were you encountering? It looks like you shouldn't need jq [at all](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/pnpm.section.md) for fetchPnpmDeps

In https://github.com/NixOS/nixpkgs/pull/537020/commits/9c73020035b23b9835f116711084f7ef468450ee, I changed it to be built with pnpm, and I ran into the same error as before: 

```
(pnpm install progress info...)
Progress: resolved 1188, reused 0, downloaded 1180, added 1188, done

devDependencies:
+ @types/node 20.19.30
+ @vitest/coverage-v8 4.1.8
+ oxfmt 0.48.0
+ oxlint 1.63.0
+ tsx 4.21.0
+ typedoc 0.28.19
+ typescript 5.9.3
+ vitest 4.1.8

Done in 2m 54.2s using pnpm v10.34.4
installPhase completed in 2 minutes 58 seconds
Running phase: fixupPhase
jq: parse error: Expected another array element at line 18, column 1
```

And in fetchPnpmDeps, there's only [this one place](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/node/fetch-pnpm-deps/default.nix#L156) that uses jq:

```bash
# Remove timestamp and sort the json files
rm -rf $storePath/{v3,v10,v11}/tmp
for f in $(find $storePath -name "*.json"); do
  jq --sort-keys "del(.. | .checkedAt?)" $f | sponge $f
done
```

I guess this is to keep the process of fetching dependencies idempotent.  
I built [nativous](https://github.com/neila-a/nativous) (one of my pnpm packages, with fewer dependencies for testing) on my machine (the same one used to build this package) using fetchPnpmDeps, and didn’t run into any jq issues. So, I’m a bit stumped. Can anyone give me some guidance?
