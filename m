From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Fri, 08 Aug 2025 19:11:23 +0000
Message-ID: <428076.c3169049246@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3169049246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently implementing that "ratchet style" check for eval consistency between nix and lix versions.

I get a different hash for `tests.devShellTools.nixos` (and `tests.devShellTools.unstructuredDerivationInputEnv`, not shown here):

```
% nix --version
nix (Nix) 2.3.18
% nix-build -A tests.devShellTools.nixos --dry-run 2>&1 | grep vm-test-run-docker-tools-nix-shell
  /nix/store/3394rsakic870g282fb92fw58pzqj5j3-vm-test-run-docker-tools-nix-shell.drv
```

```
% nix --version
nix (Lix, like Nix) 2.93.3
[...]
% nix-build -A tests.devShellTools.nixos --dry-run 2>&1 | grep vm-test-run-docker-tools-nix-shell
  /nix/store/3394rsakic870g282fb92fw58pzqj5j3-vm-test-run-docker-tools-nix-shell.drv
```

```
% nix --version
nix (Nix) 2.30.2
% nix-build -A tests.devShellTools.nixos --dry-run 2>&1 | grep vm-test-run-docker-tools-nix-shell
  /nix/store/n9wj1gig8c61cms2zl5m9vsnx9sgdizn-vm-test-run-docker-tools-nix-shell
```

Is my understanding correct, that this difference related to nix-shell is (a) known already and (b) always going to diverge at this point? Aka, do I need to make an exception for these on my ratchet check?

*These were the only differences found between Nix 2.24+ and Lix 2.91+. I have **not** compared full nixpkgs to Nix 2.3, yet.*
