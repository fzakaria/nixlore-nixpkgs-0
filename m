From: "George-Miao" <George-Miao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Sun, 16 Nov 2025 21:35:38 +0000
Message-ID: <460186.c3539387584@nixpkgs.nixlore.dev>
In-Reply-To: <460186@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#issuecomment-3539387584
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I think I know what's happening. I added

```nix
preBuild = ''
  make dune-files
'';
```

to `buildDunePackage` and replace `rocq-core` with coq and all files appeared. I don't know much about dune but seems this prebuild hook is collecting all libraries and executables to build. Without this step it won't build anything. Here's the result, which matches what I got from rocq team's flake:

```
tree -L2 /nix/store/2dvlivwwn1cpc5ybrbxnd5jnrwr21j74-ocaml4.14.2-vsrocq-language-server-2.3.3/
/nix/store/2dvlivwwn1cpc5ybrbxnd5jnrwr21j74-ocaml4.14.2-vsrocq-language-server-2.3.3/
├── bin
│   ├── vsrocqtop
│   ├── vsrocqtop_proof_worker.opt
│   ├── vsrocqtop_tactic_worker.opt
│   └── vsrocq_version_parser
├── lib
│   └── ocaml
└── share
    └── doc
```

However the make script hard coded coqc as compiler so rocq-core won't work. We need to find some way to patch this (or maybe not).
