From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonora: init at 0.42.0
Date: Mon, 14 Sep 2026 04:25:38 +0000
Message-ID: <559258.rc4002201734@nixpkgs.nixlore.dev>
In-Reply-To: <559258.patch.da3b83150f09@nixpkgs.nixlore.dev>
References: <559258@nixpkgs.nixlore.dev> <559258.patch.da3b83150f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559258#discussion_r4002201734
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix

this whole fixupPhase with patchelf and wrapping can be removed by replacing `alsa-lib` in `buildInputs` with `alsa-lib-with-plugins`, and adding `autoPatchelfHook` to move `wayland` and `vulkan-loader` to `runtimeDependencies`, as seen here (ignore all the darwin-related logic): https://github.com/camuward/sonora/blob/5019c8eeadc252afb433ee0b914eda842895a2c8/flake.nix#L148-L165
