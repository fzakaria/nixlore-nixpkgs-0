From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhuffle: init at 0.4.0
Date: Mon, 07 Sep 2026 12:22:33 +0000
Message-ID: <560825.rc3949675437@nixpkgs.nixlore.dev>
In-Reply-To: <560825.patch.f66bdc8516ff@nixpkgs.nixlore.dev>
References: <560825@nixpkgs.nixlore.dev> <560825.patch.f66bdc8516ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560825#discussion_r3949675437
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhuffle/package.nix b/pkgs/by-name/rh/rhuffle/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ctylim/rhuffle/commit/2d750a5a6b372bd4c1f138e4879f200ac1a9cc09.patch";
> +      hash = "sha256-6AVfjtomT47+0DEGdiCb7wVpeRN37slRqzJ2geQx/hI=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-vd5Z4mtOJzUwv9AXb7aRfF9UjOq0KGsaiP0kIkoBWhQ=";

```
┏━ 5 Errors:
┃ error: Cannot build '/nix/store/vy2xnjaz6l3s4wr3c565y63lywhby3wm-review-shell.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/lny0kb3in2m5ahy068phgwh3zsv6lsbv-review-shell
┃ error: Cannot build '/nix/store/y7g1x6897sawf34ylcr380v21kjkpqwi-rhuffle-0.3.3.drv'.
┃        Reason: 2 dependencies failed.
┃        Output paths:
┃          /nix/store/94vfv5mykc6r7qhr8gssvjanqkx2l46l-rhuffle-0.3.3
┃ error: Cannot build '/nix/store/zi35r7qc4qnxlls75s9gll68pc81kdy1-rhuffle-0.3.3-vendor.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/ck1rp384cb519777hh1hyw82fhsadx55-rhuffle-0.3.3-vendor
┃ error: Cannot build '/nix/store/03yf2rc6sbh6p88jhk5c7gsbkdpzijga-rhuffle-0.3.3-vendor-staging.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/g7mkigrkn2j1zk8w974bs26wp59wyg9q-rhuffle-0.3.3-vendor-staging
┃ error: hash mismatch in fixed-output derivation '/nix/store/qf48pbh7amf4bmjsidqw32q5s5sny5ai-source.drv':
┃          specified: sha256-pcARCNuho9NFiBHMR66UY3QuS/Xm9gXfVy4HpuZqgio=
┃             got:    sha256-mvaUyzKMNy7BjjuWaRIWa0p6X1OFIFW6SsvCFjDyGNU=
┣━ Dependency Graph:
┃    ┌─ ✔ 2d750a5a6b372bd4c1f138e4879f200ac1a9cc09.patch
┃    │        ┌─ ✔ pythoncheck.sh
┃    │     ┌─ ✔ pythoncheck.sh
┃    │     ├─ ✔ python3-3.14.7-env ⏱ 1s
┃    │  ┌─ ✔ replace-workspace-values
┃    │  │              ┌─ ↓ ✔ python3.14-pyflakes-3.4.0 1.1MiB
┃    │  │           ┌─ ↓ ✔ python3.14-flake8-7.3.0 645.5KiB
┃    │  │        ┌─ ✔ pythoncheck.sh
┃    │  │     ┌─ ✔ pythoncheck.sh
┃    │  │     │  ┌─ ↓ ✔ python3.14-requests-2.34.2 794.7KiB
┃    │  │     ├─ ✔ python3-3.14.7-env ⏱ 1s
┃    │  │  ┌─ ✔ fetch-cargo-vendor-util
┃    │  ├─ ⏸ rhuffle-0.3.3-vendor-staging
┃    ├─ ⏸ rhuffle-0.3.3-vendor
┃    ├─ ⚠ source failed with hash mismatch after ⏱ 0s
┃ ┌─ ⏸ rhuffle-0.3.3
┃ ⏸ review-shell
```
