From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-manual-7.3
Date: Sat, 24 Oct 2026 23:08:28 +0000
Message-ID: <577968.c6390700612@nixpkgs.nixlore.dev>
In-Reply-To: <577968@nixpkgs.nixlore.dev>
References: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968#issuecomment-6390700612
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From doing some investigation, it seems that the newest `sphinx-build-wrapper` in Linux 7.3 introduced the following snippet:

```python3
for file in glob(os.environ["srctree"] + "/localversion*"):
  if not file.endswith(".orig"):
    with open(file, 'r', encoding='utf-8') as f:
      text = f.read()
      self.kernelversion += text
```

This isn't the first time the kernel has expected `$srctree`, even within this script, but this is the first time it's directly accessed it without a fallback. You can see further down (something that existed in previous versions of the script) that it tries to set `self.srctree` using said environment variable, and has a fallback:

```python3
self.srctree = os.environ.get("srctree")
if not self.srctree:
  self.srctree = "."
  os.environ["srctree"] = self.srctree
```

The fix seems relatively simple, somehow get `srctree` set so that the build script can correctly work. You could maybe set it in the derivation itself, so we could patch the script to replace `os.environ["srctree"]`. I'm not familiar with the kinds of conventions that are considered here, so I'm not sure of pushing a PR to fix this until I know what the most appropriate fix would be, though I hope the investigation makes it obvious what the problem is.

Optionally, maybe it'd be nice for upstream to move their `os.environ` for the `glob` so that it's below the fallback chain, rather than above it.

EDIT: This is the override I've written into my own configuration. If this is an acceptable fix, I can PR it to Nixpkgs.

```nix
linux-manual' = pkgs.linux-manual.overrideAttrs {
  env = {
    srctree = ".";
  };
};
```
