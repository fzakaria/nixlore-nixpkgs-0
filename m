From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: add meta.knownVulnerabilities
Date: Fri, 07 Nov 2025 08:45:28 +0000
Message-ID: <459173.c3501333355@nixpkgs.nixlore.dev>
In-Reply-To: <459173@nixpkgs.nixlore.dev>
References: <459173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459173#issuecomment-3501333355
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize. Regarding the release note and this [document](https://github.com/containerd/nerdctl/blob/f380cca97ba4802a9bb73232a55961dcb9cf7612/README.md?plain=1#L141), the dependencies' CVEs do not affect nixpkgs's nerdctl package.
This is because the nixpkgs package only contains the nerdctl binary, which is different from the upstream's `nerdctl-full` assets.

```console
> tree "$(nix build --no-link --print-out-paths nixpkgs/nixos-unstable#nerdctl)"
/nix/store/8vls06dw6n5bmjxyz4j1g4yypr8ix0jc-nerdctl-1.7.7
├── bin
│   └── nerdctl
└── share
    ├── bash-completion
    │   └── completions
    │       └── nerdctl.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── nerdctl.fish
    └── zsh
        └── site-functions
            └── _nerdctl

9 directories, 4 files
```
