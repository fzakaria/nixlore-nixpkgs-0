From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: modernize
Date: Tue, 22 Jul 2025 00:54:36 +0000
Message-ID: <427281.c3100185521@nixpkgs.nixlore.dev>
In-Reply-To: <427281@nixpkgs.nixlore.dev>
References: <427281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427281#issuecomment-3100185521
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's this logic in a lower, unchanged part of the file:
```
find $out/share/bcc/tools -type f -executable -print0 | \
while IFS= read -r -d ''$'\0' f; do
  bin=$out/bin/$(basename $f)
  if [ ! -e $bin ]; then
    ln -s $f $bin
  fi
  substituteInPlace "$f" \
    --replace '$(dirname $0)/lib' "$out/share/bcc/tools/lib"
done
sed -i -e "s!lib=.*!lib=$out/bin!" $out/bin/{java,ruby,node,python}gc
```

I *think* the `sed` expression could be removed because:
- A) the `$(dirname $0)/lib` substitution already sets lib to an acceptable value.
- B) `sed -i` makes the symlinks into normal files accidentally

Also, the `sed` logic is older (2018) ([link](https://github.com/NixOS/nixpkgs/commit/c52dff6d841361071804fb66ed58ba1cf4d59aeb))
than the substituteInPlace logic (2019) ([link](https://github.com/NixOS/nixpkgs/commit/ecbe18dd3beed21f0beb681105d7115537872184))
