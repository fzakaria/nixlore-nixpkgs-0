From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 14:29:09 +0000
Message-ID: <511860.c4289333930@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4289333930
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried even to enable sandbox in my /etc/nix/nix.conf directly:

Did you restart the nix-daemon afterward?

Looking at the test, I'm a little surprised that yours wouldn't fail.

https://github.com/NixOS/nixpkgs/blob/37e210688a1404a60e8611e13a7dc8f3cc070a96/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py#L894

- glob is patched to return three channels:
    - `Path("/nix/var/nix/profiles/per-user/root/channels/nixos")`
    - `Path("/nix/var/nix/profiles/per-user/root/channels/nixos-hardware")`
    - `Path("/nix/var/nix/profiles/per-user/root/channels/home-manager")`
- `is_dir` is patched to return `True`

Therefore `(channel_path / ".update-on-nixos-rebuild").exists()` should be evaluated.

`channel_path` will be an extra-sandbox path, according to your config (`/nix/var` doesn't appear):

> sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /bin/bash /bin/sh /nix/store /private/tmp /private/var/tmp /usr/lib

So that should be a permission error, which is what I'm seeing. Right?
