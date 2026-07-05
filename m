From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Sun, 05 Jul 2026 20:11:46 +0000
Message-ID: <460459.rc3525563401@nixpkgs.nixlore.dev>
In-Reply-To: <460459.rc3455911988@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.rc3455911988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r3525563401
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix

I'm not seeing symlinks that would make the `peakrdl` directory work in a way where the dependent code could have `import peakrdl` just work. I do see one symlink from the `peakrdl` to `peakrdl-cli` directory [here](https://github.com/SystemRDL/PeakRDL/blob/main/peakrdl/peakrdl_toolchain.py), but it's not even pointing at something that is useful other than showing the [version information of the package](https://github.com/SystemRDL/PeakRDL/blob/main/peakrdl-cli/src/peakrdl/__about__.py). I could be missing something here, but I think this tool just straight up has mismatching names of the project name declared in pyproject and the import name, in which case it sounds like disabling that check when it lands would be the way to go?
