From: "ebati" <ebati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 28.5.1 -> 29.1.1
Date: Sat, 22 Nov 2025 19:04:59 +0000
Message-ID: <458995.c3566973527@nixpkgs.nixlore.dev>
In-Reply-To: <458995@nixpkgs.nixlore.dev>
References: <458995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458995#issuecomment-3566973527
X-GitHub-Login: ebati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still new to nixpkgs, but if I understand correctly, this PR requires a manual update.
If that's the case, I’ve documented my findings below in case they are helpful:

- `cliRev` is currently identical to `mobyRev`.
- `mobyRev` should follow the new tag format docker-v{version} as noted in the [release announcement](https://github.com/moby/moby/releases/tag/docker-v29.0.0):
  > Starting with v29, releases are tagged with the docker- prefix (e.g., docker-v29.0.0). This only affects Go module users and package maintainers.
- Versions appear to be sourced from 
`https://github.com/moby/moby/tree/${version}/hack/dockerfile/install/*`
based on [the comment](https://github.com/NixOS/nixpkgs/blob/117cc7f94e8072499b0a7aa4c52084fa4e11cc9b/pkgs/applications/virtualization/docker/default.nix#L389).
- `runcRev` should be updated to v1.3.3, as it is the latest release and matches the version used in [installer file](https://github.com/moby/moby/blob/docker-v29.0.2/hack/dockerfile/install/runc.installer#L10).
- `containerdRev` should be updated to v2.1.5 according to [installer file](https://github.com/moby/moby/blob/docker-v29.0.2/hack/dockerfile/install/containerd.installer#L13).
- `tini` commit `369448a` appears to be the latest so no change is needed.

as a result, `docker_29` block should be:

```nix
  docker_29 =
    let
      version = "29.0.2";
    in
    callPackage dockerGen {
      inherit version;
      cliRev = "v${version}";
      cliHash = "sha256-HgHDiWVH59Q/yxJcmyxaKMQ0E0Lm/9XiXstPev/fplU=";
      mobyRev = "docker-v${version}";
      mobyHash = "sha256-UrzY1q90fEkXUpFcHeZjw/YKvwxY1mEH2hNzyNIEafU=";
      runcRev = "v1.3.3";
      runcHash = "sha256-Ci/2otySB7FaFoutmzWeVaTU+tO/lnluQfneFSQM1RE=";
      containerdRev = "v2.1.5";
      containerdHash = "sha256-P948Rn11kAENAX3qHrSmIdV6VgybbuHdOTAgcYWk2bg=";
      tiniRev = "369448a167e8b3da4ca5bca0b3307500c3371828";
      tiniHash = "sha256-jCBNfoJAjmcTJBx08kHs+FmbaU82CbQcf0IVjd56Nuw=";
    };
```

- if we use the latest versions and not the value from installer file, containerd has version v2.2.0 so its version should be updated to:

```nix
  containerdRev = "v2.2.0";
  containerdHash = "sha256-LXBGA03FTrrbxlH+DxPBFtp3/AYQf096YE2rpe6A+WM=";
```
