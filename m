From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chez: unconditional runtime crash on Darwin architectures
Date: Mon, 13 Oct 2025 01:39:15 +0000
Message-ID: <451203.c3395609784@nixpkgs.nixlore.dev>
In-Reply-To: <451203@nixpkgs.nixlore.dev>
References: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203#issuecomment-3395609784
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok maybe a stupid question, but if you run `nix build nixpkgs#chez` then `ls -R result` are there any `*.boot` files in the directory tree? Should be somewhere like `result/lib/csv10.20/tarm64osx/scheme.boot`

Hydra logs imply that they are installed with 
```log
makefiles/installsh -o "" -g "" -m 444 tarm64osx/boot/tarm64osx/petite.boot /nix/store/39ca2vhql903as75kj7bwg8wkbr05ffi-chez-scheme-10.2.0/lib/csv10.2.0/tarm64osx/petite.boot
makefiles/installsh -o "" -g "" -m 444 tarm64osx/boot/tarm64osx/scheme.boot /nix/store/39ca2vhql903as75kj7bwg8wkbr05ffi-chez-scheme-10.2.0/lib/csv10.2.0/tarm64osx/scheme.boot
```
