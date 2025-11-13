From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.8043 -> 1.0.8792, from GitHub
Date: Thu, 13 Nov 2025 18:09:14 +0000
Message-ID: <426541.c3529074280@nixpkgs.nixlore.dev>
In-Reply-To: <426541@nixpkgs.nixlore.dev>
References: <426541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426541#issuecomment-3529074280
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected `1.0.8796` as the newest version I can use without encountering weird dependency problems (from `1.0.8797` onwards):

```
Error: Git dependency node_modules/react-native-worklets-core contains install scripts, but has no lockfile, which is something that will probably break. Open an issue if you can't feasibly patch this dependency out, and we'll come up with a workaround.
If you'd like to attempt to try to use this dependency anyways, set `forceGitDeps = true`.
```

`forceGitDeps = true` doesn't help (or `npmFlags = [ "--legacy-peer-deps" ]`):

```
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/@jitsi%2flogger failed: cache mode is 'only-if-cached' but no cached response is available.
npm error A complete log of this run can be found in: /build/cache/_logs/2025-11-13T18_06_12_777Z-debug-0.log
```
