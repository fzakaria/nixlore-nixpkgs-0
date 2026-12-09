From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vcv-rack: pffft dependency source URL is gone (Bitbucket returns HTTP 410)
Date: Wed, 09 Dec 2026 00:22:23 +0000
Message-ID: <599646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599646
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)
- Stable (26.11)

### Describe the bug

`vcv-rack` no longer builds because the source for one of its vendored dependencies is fetched from a Bitbucket repository that no longer exists. The `pffft` archive URL now returns **HTTP 410 Gone**:

```
trying https://bitbucket.org/jpommier/pffft/get/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz
curl: (22) The requested URL returned error: 410
error: cannot download source from any mirror
```

The offending fetch is in [`pkgs/by-name/vc/vcv-rack/package.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/vc/vcv-rack/package.nix):

```nix
pffft-source = fetchFromBitbucket {
  owner = "jpommier";
  repo = "pffft";
  rev = "74d7261be17cf659d5930d4830609406bd7553e3";
  hash = "sha256-gYaumUeXYf3axAexGqWI/tYBs1dyebjAESo4o/DTjCA=";
};
```

The repository `bitbucket.org/jpommier/pffft` has been deleted (the project now lives at https://github.com/marton78/pffft, but that tree has been restructured and does not contain the vendored snapshot that Rack 2.6.6 expects).

### Steps to reproduce

```console
$ nix build nixpkgs#vcv-rack
…
trying https://bitbucket.org/jpommier/pffft/get/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz
curl: (22) The requested URL returned error: 410
…
error: cannot download source from any mirror
```

### Expected behaviour

`vcv-rack` should build.

### Relevant log output

```console
error: Cannot build '/nix/store/f40z0430d6j3zd2n6dbkivp5h45dwq7f-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hl46wx53m1xwka5xpq1sa1gaz0h83r5g-source
       Last 20 log lines:
       > trying https://bitbucket.org/jpommier/pffft/get/74d7261be17cf659d5930d4830609406bd7553e3.tar.gz
       > curl: (22) The requested URL returned error: 410
       > error: cannot download source from any mirror
error: Cannot build '/nix/store/a42z44bgmx8mpkwfl0csl32hhm6mw9vw-vcv-rack-2.6.6.drv'.
       Reason: 1 dependency failed.
```

### Additional context

VCV Rack publishes the exact same dependency snapshot on its own download server:

- https://vcvrack.com/downloads/dep/pffft.zip

That archive unpacks to the **identical recursive hash** as the old Bitbucket tarball (`sha256-gYaumUeXYf3axAexGqWI/tYBs1dyebjAESo4o/DTjCA=`, i.e. `084csgqa6f1a270bhybjayrh3mpyi2jimc87qkdgsqcp8ycsx1l1` in nix32), so this is purely a URL change. Because the fixed-output hash is unchanged, no downstream derivation outputs change either.

Suggested fix (the same approach as the earlier #108287, which was later reverted):

```diff
-  pffft-source = fetchFromBitbucket {
-    owner = "jpommier";
-    repo = "pffft";
-    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
+  pffft-source = fetchzip {
+    url = "https://vcvrack.com/downloads/dep/pffft.zip";
     hash = "sha256-gYaumUeXYf3axAexGqWI/tYBs1dyebjAESo4o/DTjCA=";
   };
```

(`fetchFromBitbucket` can then be dropped from the function arguments; `fetchzip` needs to be added.)

I have verified this replacement builds `vcv-rack-2.6.6` successfully and produces the exact same store path as the unmodified derivation.

### Notify maintainers

@nathyong @jpotier @ddelabru (from `meta.maintainers`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599646
