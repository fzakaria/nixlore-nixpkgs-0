From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 29 -> 31
Date: Thu, 02 Oct 2025 15:50:37 +0000
Message-ID: <447746.c3361956472@nixpkgs.nixlore.dev>
In-Reply-To: <447746@nixpkgs.nixlore.dev>
References: <447746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447746#issuecomment-3361956472
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. 

Looking at the new code for this feature (around https://gitlab.archlinux.org/archlinux/arch-install-scripts/-/commit/e7578face228948f0c20cd2e2dd7a9ab014dd4a5#b904e829af1ef6350de5695ef625709b7ac5c41e_47_97) makes me think this is getting out into the kind of dynamic arg construction behavior that may require some manual patching.

resholve can't really know what's in the array without being able to execute all of the code that builds it (and that's why it complained). It'll generally work if the things in the array exist and/or are on PATH and fail otherwise.

The most-obvious thing I see is the hardcoded /bin/bash on line 97. Are you testing it on NixOS or with Nix on another Linux? I'd expect it to fail on NixOS.

(systemd-run on line 77 and setpriv on line 94 are also probably left up to PATH, but I'm also guessing we *have* to do that here for this to work on non-NixOS Linuxes.)
