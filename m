From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typstPackages.meander: Does not have hy-dro-gen dependency
Date: Mon, 29 Jun 2026 12:05:16 +0000
Message-ID: <507682.c4832335544@nixpkgs.nixlore.dev>
In-Reply-To: <507682@nixpkgs.nixlore.dev>
References: <507682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507682#issuecomment-4832335544
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cherrypiejam if you ever want to update the Typst update script, I was playing with Typst this weekend and rather than using a regex to discover dependencies, you can do something like this (in fish syntax):

```fish
set dir $(mktemp -d)

set lib $(fq .package.entrypoint /path/to//typst.toml)

set dep_json $(typst c --package-cache-path $dir -f pdf --deps - --deps-format json $lib /dev/null 2> /dev/null)

echo $deps_json | jq --arg dir $dir '.inputs | map(select(startswith($dir) and endswith("typst.toml"))) | map(ltrimstr($dir))'
```
