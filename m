From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_JADX_1.5.0_=E2=86=92_1.5.2?=
Date: Wed, 07 Jan 2026 15:28:17 +0000
Message-ID: <427621.c3719414907@nixpkgs.nixlore.dev>
In-Reply-To: <427621@nixpkgs.nixlore.dev>
References: <427621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427621#issuecomment-3719414907
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does anyone know how to update this?

I have already updated the package and opened a PR here: https://github.com/NixOS/nixpkgs/pull/477759.

> I found [this blog post](https://britter.dev/blog/2025/01/02/gradle-nix/) explaining how to package programs built with gradle. But that does not properly work for me, I think.

If you are interested in maintaining package built with gradle, I recommend checking the official documentation: https://nixos.org/manual/nixpkgs/unstable/#gradle.

> Also, how do I need to update the no-native-deps.diff patch?

Regarding updating the patch, here is the workflow I used:

```bash
# Clone the upstream repository
git clone https://github.com/skylot/jadx.git
git -C jadx checkout v1.5.3

# Make the necessary changes in the jadx directory...
git -C jadx diff > pkgs/by-name/ja/jadx/nix-build.patch

# Update the mitmCache
nix build -L .#jadx.mitmCache.updateScript
./result

# Build the package
nix build -L .#jadx
```
