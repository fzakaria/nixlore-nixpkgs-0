From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Thu, 18 Dec 2025 22:50:17 +0000
Message-ID: <471058.c3672581578@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3672581578
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like those errors are coming from a few `.gitkeep` files:
```
$ /nix/store/8pdxldp0i9xlglkkiry84nk1zpsng4g0-sigtool-0.1.3/bin/codesign --force -s- build/mpv.app/Contents/MacOS/.gitkeep
libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
Abort trap: 6              /nix/store/8pdxldp0i9xlglkkiry84nk1zpsng4g0-sigtool-0.1.3/bin/codesign --force -s- build/mpv.app/Contents/MacOS/.gitkeep
```
However this seems like it's known and has been that way for a while: <https://github.com/mpv-player/mpv/pull/13874#discussion_r1564932600> and patching it to skip attempting to sign those changes nothing.

And because everything ultimately runs (it's only the version check hook that fails, building otherwise succeeds), it seems like the signing is actually working, just something about the sandbox environment is problematic.
