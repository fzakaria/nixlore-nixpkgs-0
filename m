From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 00:25:51 +0000
Message-ID: <454770.c3445324788@nixpkgs.nixlore.dev>
In-Reply-To: <454770@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3445324788
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jart thank you for the feedback.
here are the changes
* used double-conversion from nixpkgs
* made it a shared library (nixpkgs is all dynamicallyl linked)
* created a "dev" output with the header files.

```
> nix build .#jart-jsoncpp
> tree result
result
└── lib
    └── libjson.so

2 directories, 1 file

>nix build .#jart-jsoncpp.dev
> tree result-dev
result-dev
├── include
│   └── json.h
├── lib
│   └── pkgconfig
│       └── json.cpp.pc
└── nix-support
    └── propagated-build-inputs
````
