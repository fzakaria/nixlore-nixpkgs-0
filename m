From: "Gnarflord" <Gnarflord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/boot.zfs: Can't import pool without mounting, does not respect canmount=noauto
Date: Fri, 26 Dec 2025 13:49:01 +0000
Message-ID: <474335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474335
X-GitHub-Login: Gnarflord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I have a ZFS pool `beta-tank` which contains an ecrypted dataset called `alpha-datengrab`. This dataset is used as a backup destination in a zero-trust setup, meaning that the NixOS host receives encrypted ZFS snapshots but cannot decrypt the pool as it does not possess the key.

If I don't specify any further options the pool will be exported when shutting down and after booting it won't be visible. I have to manually execute `zpool import beta-tank`.

I would have expected the option `boot.zfs.extraPools = [ "beta-tank" ]` to import the pool without trying to mount any datasets. What happens instead is that the generated import service tries to also load any keys that may exist in the pool. This causes my system to hang upon boot because it uses `systemd-ask-password` to retrieve the key, which is not ideal for my headless server.

The faulty logic is in nixos/modules/tasks/filesystems/zfs.nix https://github.com/NixOS/nixpkgs/blob/a2eef3d4a9e42d1bfb122c4ca9550544ec7ccab1/nixos/modules/tasks/filesystems/zfs.nix#L206

In my case the generated `zfs-import-beta-tank-start` script looks like this:
```
if ! poolImported "beta-tank"; then
  echo -n "importing ZFS pool \"beta-tank\"..."
  # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
  for _ in $(seq 1 60); do
    poolReady "beta-tank" && poolImport "beta-tank" && break
    sleep 1
  done
  poolImported "beta-tank" || poolImport "beta-tank"  # Try one last time, e.g. to import a degraded pool.
fi
if poolImported "beta-tank"; then



  /nix/store/m8wxq67dlxyrxzw80i76fn04alq19a14-zfs-user-2.3.5/sbin/zfs list -rHo name,keylocation,keystatus -t volume,filesystem beta-tank | while IFS=$'\t' read -r ds kl ks; do
  {
  if [[ "$ks" != unavailable ]]; then
    continue
  fi
  case "$kl" in
    none )
      ;;
    prompt )
      tries=3
      success=false
      while [[ $success != true ]] && [[ $tries -gt 0 ]]; do
        /nix/store/2jfxgvg1fqabjp65aqdrk50ljfmkd6pl-systemd-258.2/bin/systemd-ask-password  --timeout=0 "Enter key for $ds:" | /nix/store/m8wxq67dlxyrxzw80i76fn04alq19a14-zfs-user-2.3.5/sbin/zfs load-key "$ds" \
          && success=true \
          || tries=$((tries - 1))
      done
      [[ $success = true ]]
      ;;
    * )
      /nix/store/m8wxq67dlxyrxzw80i76fn04alq19a14-zfs-user-2.3.5/sbin/zfs load-key "$ds"
      ;;
  esac
  } < /dev/null # To protect while read ds kl in case anything reads stdin
done

  echo "Successfully imported beta-tank"
else
  exit 1
fi
```
Running the command shows:
```
> zfs list -ro name,keylocation,keystatus -t volume,filesystem beta-tank
NAME                       KEYLOCATION  KEYSTATUS
beta-tank                  none         -
beta-tank/alpha-datengrab  prompt       unavailable
```
The current logic will iterate over all datasets within a pool and try to retrieve keys for any dataset with a keylocation set to prompt.

In my opinion there should be a decoupling between importing pools, loading keys and mounting datasets. I would have expected that setting for example the ZFS option to `canmount=no` or `canmount=noauto` would stop nixOS from automatically asking for dataset keys upon boot.

### Steps to reproduce

- Create encrypted ZFS dataset, unload the key
- Add pool to `boot.zfs.extraPools`
- Reboot and get asked for decryption password

### Expected behaviour

I would have expected a way to import pools without automatically loading keys for any child datasets.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.2403.76701a179d3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/1lvfcfvk3mz6pmrh63ljhfz7v9hw1aca-nixos-25.11/nixos`
```
### Notify maintainers

@ElvishJerricco
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474335
