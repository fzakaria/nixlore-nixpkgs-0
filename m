From: "darshanperez" <darshanperez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris (mbedtls_2 dependency)
Date: Wed, 05 Nov 2025 03:12:42 +0000
Message-ID: <454995.c3489043771@nixpkgs.nixlore.dev>
In-Reply-To: <454995@nixpkgs.nixlore.dev>
References: <454995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454995#issuecomment-3489043771
X-GitHub-Login: darshanperez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additionally to lutris I reproduced that dolphin-emu also fails due to a dependency on mbedtls_2 (nixos-25.05 to)
The affected file and line are:

[https://github.com/NixOS/nixpkgs/blob/c8aa8cc00a5cb57fada0851a038d35c08a36a2bb/pkgs/by-name/do/dolphin-emu/package.nix](line28), line 28 (dolphin-emu)

contains a reference to mbedtls_2

output from my run: 
```console
$ sudo nixos-rebuild build --flake ~/nixos --show-trace |& grep 'while evaluating derivation' 

… while evaluating derivation 'dolphin-emu-2503a`
```

:,)) thanks and I'm new to NixOS, apologies if this isn't the correct way to report issues
