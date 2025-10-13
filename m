From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 01:49:57 +0000
Message-ID: <451203.c3395622489@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395622489
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually just looking at this anyway. With the broken result, this is the tree:
```
matt: ~/staging/nixpkgs (chezDarwin) $ tree result
result
├── bin
│   ├── petite -> ../lib/csv10.2.0/ta6osx/petite
│   ├── scheme -> ../lib/csv10.2.0/ta6osx/scheme
│   └── scheme-script -> ../lib/csv10.2.0/ta6osx/scheme-script
├── lib
│   └── csv10.2.0
│       └── ta6osx
│           ├── libkernel.a
│           ├── main.o
│           ├── petite
│           ├── petite.boot
│           ├── revision
│           ├── scheme
│           ├── scheme-script
│           ├── scheme-script.boot
│           ├── scheme.boot
│           └── scheme.h
├── nix-support
│   └── setup-hook
└── share
    └── man
        └── man1
            ├── petite.1.gz
            └── scheme.1.gz

9 directories, 16 files
```

The working commit I identified has more artifacts (the libraries that are now taken from nixpkgs in the newer package) but in both cases you've got `scheme.boot`.
