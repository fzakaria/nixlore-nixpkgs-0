From: "pupto-bismol" <pupto-bismol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: rename to awww, 0.11.2 -> 0.12.0
Date: Thu, 08 Jan 2026 01:42:57 +0000
Message-ID: <459649.c3721543798@nixpkgs.nixlore.dev>
In-Reply-To: <459649@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649#issuecomment-3721543798
X-GitHub-Login: pupto-bismol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gliczy quick update

With [this PR](https://codeberg.org/LGFae/awww/commit/a132243eb4989c2cce22656b8f038bc8bf710f12) it appears as if the binaries have been renamed. Also, fwiw, the codeberg project contains a [`flake.nix`](https://codeberg.org/LGFae/awww/src/branch/main/flake.nix#L47) now (not sure if that was recent) with a nix build for the project using `buildRustPackage`, so it looks like the package is likely already being built to more-or-less nixpkgs standards? Hopefully that makes adding it more or less a copy+paste.

Or, maybe someone could just ask @LGFae to be the maintainer for nixpkgs as well considering it looks like a quick addition.

package meta for reference, with `mainProgram` changed as well, so for sure the binary name is fixed on the codeberg now:

```nix
meta = {
  description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
  license = lib.licenses.gpl3;
  platforms = lib.platforms.linux;
  mainProgram = "awww";
};
```


(quick edit): actually, hold on. I'm quite stupid I just realised you meant a new tag of the *awww* project release, oops. Ignore this. But you *could* probably just copy the code from the project flake and have that work, if needed.
