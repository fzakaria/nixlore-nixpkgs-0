From: "zzjrabbit" <zzjrabbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: microsoft-edge
Date: Thu, 19 Feb 2026 08:36:31 +0000
Message-ID: <492012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492012
X-GitHub-Login: zzjrabbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I am trying to upgrade my packages, and downloading microsoft-edge caused 404 error.
I found that nixpkgs is downloading it from this url: https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_145.0.3800.58-1_amd64.deb,
but v145 does not exist in the stable channel. In fact, it's in the beta channel.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/b4vp3rljcdqsjfmfba4bx363f5i5gwnf-microsoft-edge-stable_145.0.3800.58-1_amd64.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/pvmkjpxgpqjlwp93aqni1cbhpyc33r1n-microsoft-edge-stable_145.0.3800.58-1_amd64.deb
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_145.0.3800.58-1_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download microsoft-edge-stable_145.0.3800.58-1_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/b4vp3rljcdqsjfmfba4bx363f5i5gwnf-microsoft-edge-stable_145.0.3800.58-1_amd64.deb.drv
error: Cannot build '/nix/store/4yrkjzar4d61fkshi1p0bhwr7mbcnzxv-microsoft-edge-145.0.3800.58.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yi2r8gwdb3zhcfznhi2xn93l8hhbipa1-microsoft-edge-145.0.3800.58
error: Cannot build '/nix/store/3wlavwpnh8nbgyn6ypxskzzvnc03vhxj-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l3h9a7nlag1kx1fvjjhxrjadw4236n15-home-manager-path
error: Cannot build '/nix/store/m85b0pmxih2472vkbvf963pqj1dnac7k-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/17vcwsxfrmx56xc5zb073cm5wynrkbyy-home-manager-generation
error: Cannot build '/nix/store/4nc3pyya7maq670s041w4y8r6c13awrq-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y88kkhhj6fqvs7iakgqkqfnaif1mgh6j-user-environment
error: Cannot build '/nix/store/506w4rl3lzzvh2immvvddd7z6msy49fc-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i91amvmkhrd0hki1d8cy4v5np65c9cvy-etc
error: Cannot build '/nix/store/a3bkw0mpskjiyjafyw537vafsb3zjxns-nixos-system-raca-26.05.20260217.0182a36.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4wrnyfk5ph70akkvy5jwvdlbp7fd3825-nixos-system-raca-26.05.20260217.0182a36
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-lqx1, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@Daholli @ulrikstrid @maeve-oake @leleuvilela @bricklou @jonhermansen @iedame

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492012
