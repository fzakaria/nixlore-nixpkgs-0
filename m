From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flannel
Date: Wed, 15 Jul 2026 00:30:56 +0000
Message-ID: <542009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542009
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Flannel 0.28.6 was successfully built in #539225, but theyve since updated the release or something and now theres an FOD error.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
➜  ~ nix-build -A flannel https://github.com/r-ryantm/nixpkgs/archive/7d37ea48101d62de51c122156d9c0e3456dee1f8.tar.gz
unpacking 'https://github.com/r-ryantm/nixpkgs/archive/7d37ea48101d62de51c122156d9c0e3456dee1f8.tar.gz' into the Git cache...
these 3 derivations will be built:
  /nix/store/5yqjclqrlfbx4pqnsbd0z5h3zm6nqp5w-source.drv
  /nix/store/4s93k0z57mz024q4gyklrrn222vdvjl3-flannel-0.28.6-go-modules.drv
  /nix/store/fqrfzb9sjbbw1hchw41i7gw8rb5ccr5n-flannel-0.28.6.drv
these 18 paths will be fetched (64.4 MiB download, 236.3 MiB unpacked):
  /nix/store/jbkfqpgxnnxwnxpvzjw0bjb9p899fpjq-curl-8.20.0
  /nix/store/k0ha2r9v214m0gg1hl688a0y5149y1q3-curl-8.20.0-bin
  /nix/store/0kdxyv90bclwbvw10fr28j5i16zrr9m8-curl-8.20.0-dev
  /nix/store/nwpiyrf0dxk776ysb6jkfwcvmfsa4sdx-curl-8.20.0-man
  /nix/store/gb0njhqswlc5n127ikgyikvq39r40l6f-go-1.26.4
  /nix/store/90n49069jcmw024l1jp72ai9dj5lmilh-krb5-1.22.2
  /nix/store/w89lngipd4prsb03m5fkpf4x3036scl0-krb5-1.22.2-dev
  /nix/store/a6932cfi2zzgx1qsyrgd1fqh9491c05r-krb5-1.22.2-lib
  /nix/store/w5lmwpf3abphzw1wcfy40a3sb2djw9gl-libssh2-1.11.1
  /nix/store/b6dac7q3270fhwxr0glxi35hrhw2v97r-libssh2-1.11.1-dev
  /nix/store/lfkkl8qiwp5910xylcxf3256hl5r0ri7-mirrors-list
  /nix/store/c9bpnmih30f3mc686nzv8z7h72j7g59k-nghttp2-1.69.0
  /nix/store/bf4w9hbfia75s34k42gxsn1x59whrck0-nghttp2-1.69.0-dev
  /nix/store/n1xnarcyxxkgcs5h23l8ryk0avdmsk3k-nghttp2-1.69.0-lib
  /nix/store/ci20by4f9vjkpy322f631qcwv6l5z32j-openssl-3.6.2
  /nix/store/rxwvcdybfbjf92p392yslfqxy75gz72m-openssl-3.6.2-bin
  /nix/store/a8jlbhcp8p38gz1lfxrkrb6359ksc9fx-openssl-3.6.2-dev
  /nix/store/pr27j8nm0xl52pq4ylncj9kwjw3b84mk-stdenv-linux
copying path '/nix/store/gb0njhqswlc5n127ikgyikvq39r40l6f-go-1.26.4' from 'https://cache.nixos.org'...
copying path '/nix/store/lfkkl8qiwp5910xylcxf3256hl5r0ri7-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/nwpiyrf0dxk776ysb6jkfwcvmfsa4sdx-curl-8.20.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/c9bpnmih30f3mc686nzv8z7h72j7g59k-nghttp2-1.69.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pr27j8nm0xl52pq4ylncj9kwjw3b84mk-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/n1xnarcyxxkgcs5h23l8ryk0avdmsk3k-nghttp2-1.69.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/ci20by4f9vjkpy322f631qcwv6l5z32j-openssl-3.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bf4w9hbfia75s34k42gxsn1x59whrck0-nghttp2-1.69.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a6932cfi2zzgx1qsyrgd1fqh9491c05r-krb5-1.22.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/w5lmwpf3abphzw1wcfy40a3sb2djw9gl-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rxwvcdybfbjf92p392yslfqxy75gz72m-openssl-3.6.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/a8jlbhcp8p38gz1lfxrkrb6359ksc9fx-openssl-3.6.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jbkfqpgxnnxwnxpvzjw0bjb9p899fpjq-curl-8.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/90n49069jcmw024l1jp72ai9dj5lmilh-krb5-1.22.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b6dac7q3270fhwxr0glxi35hrhw2v97r-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w89lngipd4prsb03m5fkpf4x3036scl0-krb5-1.22.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/k0ha2r9v214m0gg1hl688a0y5149y1q3-curl-8.20.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/0kdxyv90bclwbvw10fr28j5i16zrr9m8-curl-8.20.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/5yqjclqrlfbx4pqnsbd0z5h3zm6nqp5w-source.drv'...
structuredAttrs is enabled

trying https://github.com/flannel-io/flannel/archive/v0.28.6.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100  2.25M 100  2.25M   0      0  1.46M      0   00:01   00:01          2.09M
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/5yqjclqrlfbx4pqnsbd0z5h3zm6nqp5w-source.drv':
         specified: sha256-djPi4dgG9iR7K5c9NhMVJI1xdBmCX39+G/zt6dDRZx8=
            got:    sha256-sqpsUAKBza96AMQMUCG94KOht5ExnHRLR7eGna3m3Xg=
error: Cannot build '/nix/store/fqrfzb9sjbbw1hchw41i7gw8rb5ccr5n-flannel-0.28.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v025d2js527mi3fs6chhi568xjl1x1c0-flannel-0.28.6
```

### Additional context

_No response_

### System metadata

➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260713.6cdc7fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/8jllsga98xcrncrn7y12ww7yn7fv78k0-source`

### Notify maintainers
@johanot 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542009
