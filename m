From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pyml: fix hash mismatch error
Date: Thu, 18 Dec 2025 10:00:03 +0000
Message-ID: <471233.r3591822625@nixpkgs.nixlore.dev>
In-Reply-To: <471233@nixpkgs.nixlore.dev>
References: <471233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471233#pullrequestreview-3591822625
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why the hash changed...

also it seems that the repo got moved to https://github.com/ocamllibs/pyml

```console
# with unpack
$ nix store prefetch-file --json --unpack $(nix eval --raw '.#ocamlPackages.pyml.src.url')
{
  "hash": "sha256-WPtmj9EEs7P72OXWJg1syIrbLuh7u4V4W4nyozXmSa0=",
  "storePath": "/nix/store/xal1js6vjpy1nsr768gmbn63ld7byh86-20231101.tar.gz"
}
# without unpack but doesnt match with the original hash???
$ nix store prefetch-file --json $(nix eval --raw '.#ocamlPackages.pyml.src.url')
{
  "hash": "sha256-cOCNg315n43Y3Wv9C/97dYZi8NopX/gpU4J94WRYndk=",
  "storePath": "/nix/store/h7nprwg06wb43kgigbjfb8yryzqrwqs7-20231101.tar.gz"
}
```

maybe they force pushed the tag or smth
