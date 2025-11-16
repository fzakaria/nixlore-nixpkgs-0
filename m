From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs: fails with "chmod: [script]: new permissions are [...], not [...]"
Date: Sun, 16 Nov 2025 23:24:22 +0000
Message-ID: <462298.c3539472490@nixpkgs.nixlore.dev>
In-Reply-To: <462298@nixpkgs.nixlore.dev>
References: <462298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462298#issuecomment-3539472490
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say a, not u, so that all the permissions are coherent. (u might work, but a still seems safer.)

but `chmod a-w` doesn't undo `chmod a+w`! we aren't trying to permanently change the perms at all here, we're just setting the script writable for long enough to fix the shebang, so we should only change the permission we actually tested and need, which was user write.

however!

I did some more investigation and there's a more serious bug in `patchShebangs`, which is that `restoreReadOnly` isn't reset on each loop iteration -- despite being defined with `local` in the loop, that just makes it function-local, not loop-local, so once you meet *any* read-only file, `restoreReadOnly` is permanently `true` from then on. This means that e.g. mode 777 scripts are also affected, which are much more common than mode 575 scripts.

just to confirm `local` works like this, you can try:

```
function f() {
  for i in a b c
  do
    local v
    if [ "$i" == b ]; then
      v=true
    fi
    echo $i: $v
  done
}
f
```

which I ran and got:

```
a:
b: true
c: true
```

Replacing with `local v=` (with no value) is enough to get the behaviour the code expects.

I'll fix this in my PR, but it might take a bit more thought to write a test case which catches this.
