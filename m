From: "majabojarska" <majabojarska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_25: 1.25.5 -> 1.25.7
Date: Mon, 16 Feb 2026 23:19:29 +0000
Message-ID: <490914.c3910941557@nixpkgs.nixlore.dev>
In-Reply-To: <490914@nixpkgs.nixlore.dev>
References: <490914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490914#issuecomment-3910941557
X-GitHub-Login: majabojarska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially filed this this to facilitate an update of  the k3s 1.35 release train, which requires Go >= 1.25.6.

See following error resulting from executing [k3s/update-script.sh](https://github.com/NixOS/nixpkgs/blob/af0ef3dfb5518b280f01fd0ea83cae908b093b63/pkgs/applications/networking/cluster/k3s/update-script.sh) for minor version `35`.

```sh
./update-script.sh 35

### Trimmed

Error: 
   0: failed to find the hash from error messages
      stdout: 
      stderr:
      warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
      this derivation will be built:
        /nix/store/8z322wlncyla13zw6azjnspgspbvsxd0-k3s-1.35.1+k3s1-go-modules.drv
      building '/nix/store/8z322wlncyla13zw6azjnspgspbvsxd0-k3s-1.35.1+k3s1-go-modules.drv'...
      error: Cannot build '/nix/store/8z322wlncyla13zw6azjnspgspbvsxd0-k3s-1.35.1+k3s1-go-modules.drv'.
             Reason: builder failed with exit code 1.
             Output paths:
               /nix/store/razbxlmc92fhf24lxr7yj9wp65krv8vz-k3s-1.35.1+k3s1-go-modules
             Last 10 log lines:
             > Running phase: unpackPhase
             > unpacking source archive /nix/store/v5j5wjc1js4ic5wxfljy12x1fvmz2r9a-k3s
             > source root is k3s
             > Running phase: patchPhase
             > applying patch /nix/store/610m8pclj6jwhjhkpkab1q79xi5bp3jy-go_runc_require.patch
             > patching file scripts/package-cli
             > Running phase: updateAutotoolsGnuConfigScriptsPhase
             > Running phase: configurePhase
             > Running phase: buildPhase
             > go: go.mod requires go >= 1.25.6 (running go 1.25.5; GOTOOLCHAIN=local)
             For full logs, run:
               nix-store -l /nix/store/8z322wlncyla13zw6azjnspgspbvsxd0-k3s-1.35.1+k3s1-go-modules.drv
```

However, since Golang [is being defaulted to 1.26](https://github.com/NixOS/nixpkgs/pull/490142/changes#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R7881) in staging (and soon in the `2025.11` release train), I'm closing this PR.

This is in line with the [nixpkgs Go build support policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy):
> Go only ever has two supported toolchains. With a new minor release, the second last Go toolchain is automatically end of life, meaning it won't receive security updates anymore.
