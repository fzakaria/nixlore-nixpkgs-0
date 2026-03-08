From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Sun, 08 Mar 2026 07:36:37 +0000
Message-ID: <491173.rc2901485986@nixpkgs.nixlore.dev>
In-Reply-To: <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev> <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#discussion_r2901485986
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvz-portable/package.nix b/pkgs/by-name/pv/pvz-portable/package.nix

Both `pvz-portable.sh` and `pvzp-v4-converter.py` get installed with unpatched shebangs. You probably want `patchShebangs $out/bin` in `postFixup`, or wrap them with `makeShellWrapper`/`makeWrapper`.
