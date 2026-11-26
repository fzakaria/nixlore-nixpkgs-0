From: "torutofu" <torutofu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetchedMavenDeps
Date: Thu, 26 Nov 2026 01:25:13 +0000
Message-ID: <480108.c7179754377@nixpkgs.nixlore.dev>
In-Reply-To: <480108@nixpkgs.nixlore.dev>
References: <480108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480108#issuecomment-7179754377
X-GitHub-Login: torutofu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this with [raeva](https://github.com/raeva-io/raeva) (a Maven lockfile CLI I maintain) on gol 1.2.0 from #475461, with plugins locked:

```toml
[plugins]
lock = true
goals = ["assembly:single"]
trace = ["compile", "assembly:single", "-Dmaven.test.skip=true"]
```

I committed the lock, then ran `raeva sync --frozen && raeva export-m2 --m2-path out` twice, 40 minutes apart, each from a fresh clone and an empty cache. Same 3062 files both times:

```
$ find . -type f | LC_ALL=C sort | xargs shasum -a 256 | shasum -a 256
e5b8a7c40f883a0c92b2b29401b2eb7692dfb29c0e6fbb81b2f41711f2db46c4  -
```

and `mvn -o` built from it. Caveats: one machine (macOS arm64), and metadata file names include the repository id, so a different mirror in settings.xml gives a different hash.
