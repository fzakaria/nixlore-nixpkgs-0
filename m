From: "themiserymaker" <themiserymaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ankama-launcher
Date: Thu, 25 Dec 2025 17:46:44 +0000
Message-ID: <474164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474164
X-GitHub-Login: themiserymaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

The hash provided by wayback machine doesn't match the hash mentioned in the package declaration. [See here](https://github.com/NixOS/nixpkgs/blob/bccbca19b995fe566b161e920171b79ba70ddb8d/pkgs/by-name/an/ankama-launcher/package.nix#L15). I was going to update the package earlier and in the process I noticed that the website to download the Appimage now blocks requests made by wayback machine. Therefore I'm opening this issue for documentation purposes as I'm going to submit a fix the following days. Since Ankama still doesn't encode a version in the download link, an automatic download, even though it's possible, like such:

```nix
src = fetchurl {
    url = "https://download.ankama.com/launcher-dofus/full/linux";
    name = "ankama-launcher-bypass.AppImage";
    hash = "sha256-dWpBY/8clQT16lIPUR+y346MwRsHPU0M4ir/E9BqpwE=";
    curlOptsList = [
      "-A" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
      "-H" "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8"
      "-H" "Accept-Language: en-US,en;q=0.5"
      "-H" "Accept-Encoding: gzip, deflate, br"
      "-e" "https://www.ankama.com/"
      "-L"
    ];
  };
```

is not a viable option. The Appimage will now have to be manually uploaded to a mirror. Waybackmachine supports that as well and I'll work on a fix in the following days.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/p08jp5m7j76k8f2vmdymkwh5py21gzcy-ankama-launcher-bypass.AppImage.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-dWpBY/8clQT16lIPUR+y346MwRsHPU0M4ir/E9BqpwE=
error: Cannot build '/nix/store/skc3xvflzav3ppwvy8f23y26377mcfna-ankama-launcher-3.13.18-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h19y2yxyhgrqhasj5qnkh81nvdiwg3h8-ankama-launcher-3.13.18-extracted
error: Cannot build '/nix/store/390w8z4f8pap96bhpxhxkz9rxqsxifsg-ankama-launcher-3.13.18.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zqnfmzmv0yv7972pzrzgjcg03sygf9wm-ankama-launcher-3.13.18
error: Cannot build '/nix/store/kzsh4qk6biqdna1wbg3mcwqmcb9gapwy-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jbs09anpd9ssv6mv0pazakx357dfyxf8-home-manager-path
error: Cannot build '/nix/store/i7a7mkfqcid53b7zyyw2sdyd96i258dc-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f2pa0jc9dqwskbsq7rv08jb858fq445g-home-manager-generation
error: Cannot build '/nix/store/80al7b0cjq5h7q1224pk05q8nnfzkvqd-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9shclf5q31fq7vxrbcna7iyal0831bfv-user-environment
error: Cannot build '/nix/store/yhh0800qgy96cc9gmjky25wnybz6rn2p-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/97qg99i475caraga744pwyi32p62a5s9-etc
error: Cannot build '/nix/store/3jhd59gk1qg4cxdpad027p3nvf0ws4f2-nixos-system-quantum-desktop-26.05.20251225.3e2499d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s3q45l31ixs61m1id6ki2n16xqc4awh7-nixos-system-quantum-desktop-26.05.20251225.3e2499d
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/quantum/nixos-config#nixosConfigurations."quantum-desktop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

these 5 derivations will be built:
  /nix/store/s5nx5kvq2zh5my0789rhsmm914fmv0ip-Ankama-20Launcher-Setup-x86_64.AppImage.drv
  /nix/store/dd7xbknr4hy2jansj6ks9hda36cg8y1i-ankama-launcher-3.13.18-extracted.drv
  /nix/store/09z2pqvl49x9zllv7crw1vz0hpx8hlpm-ankama-launcher-3.13.18-init.drv
  /nix/store/1zqqqf7g1cdip4w1vz3qbd98925qadzj-ankama-launcher-3.13.18-bwrap.drv
  /nix/store/5ir9rnqa792h1jg0acx0ybxfbyfgf4ah-ankama-launcher-3.13.18.drv
building '/nix/store/s5nx5kvq2zh5my0789rhsmm914fmv0ip-Ankama-20Launcher-Setup-x86_64.AppImage.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20251121131316/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 180.7M 100 180.7M   0     0 24964k     0   0:00:07  0:00:07 --:--:-- 40122k
error: hash mismatch in fixed-output derivation '/nix/store/s5nx5kvq2zh5my0789rhsmm914fmv0ip-Ankama-20Launcher-Setup-x86_64.AppImage.drv':
         specified: sha256-0GI3qBt/hwRqmfvg817C5IiD8s9AYzTX6w2UAmyR02I=
            got:    sha256-wG7xg6uQJsdJR9Xu2T9PCVQb+LSyO10BveGftOrc2Uo=
error: Cannot build '/nix/store/dd7xbknr4hy2jansj6ks9hda36cg8y1i-ankama-launcher-3.13.18-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/118yrnnyi11m9rc57q43hmr85s5asaiv-ankama-launcher-3.13.18-extracted
error: Cannot build '/nix/store/5ir9rnqa792h1jg0acx0ybxfbyfgf4ah-ankama-launcher-3.13.18.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wv2lx5db99ls6q3v412rvpxfzh05x6z1-ankama-launcher-3.13.18

### Notify maintainers


@Harbiinger 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474164
