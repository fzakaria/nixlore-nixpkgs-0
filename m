From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Wed, 28 Oct 2026 16:22:47 +0000
Message-ID: <528088.rc4403196945@nixpkgs.nixlore.dev>
In-Reply-To: <528088@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#discussion_r4403196945
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix

https://github.com/user-attachments/assets/9695024e-a8e8-466a-aef5-27a2c287299c

`pkgsCross.aarch64-multiplatform.python3Packages.pyqt5` has a diff but `pkgsCross.aarch64-multiplatform.python3Packages.pyqt6` does not

Good funcs
```zsh
function nixDiff {
    local ATTR="$@"
    nix-diff $(nix eval --raw ".?rev=$(git merge-base master HEAD)#${ATTR}.drvPath" --impure) $(nix eval --raw ".#${ATTR}.drvPath" --impure)
}

function nixDiffBuildOutputs {
    local ATTR="$@"
    nix build ".#${ATTR}" -o result --log-format bar
    nix build ".?rev=$(git merge-base master HEAD)#${ATTR}" -o result1 --log-format bar || nix build ".?rev=$(git merge-base master HEAD)#${ATTR}" -o result1 --log-format bar --rebuild
    diffoscope $(chase result) $(chase result1)
}
```
