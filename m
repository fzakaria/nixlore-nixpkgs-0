From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringracers: darwin support
Date: Wed, 05 Nov 2025 22:32:40 +0000
Message-ID: <458891.rc2496408368@nixpkgs.nixlore.dev>
In-Reply-To: <458891.patch.0ccfc57fff2e@nixpkgs.nixlore.dev>
References: <458891@nixpkgs.nixlore.dev> <458891.patch.0ccfc57fff2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458891#discussion_r2496408368
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix

`$out/bin/ringracers` does not exist on darwin, so `lib.getExe` will return a non-existing path. You can see here how I solved this for wesnoth, as symlinking application binaries is problematic on macOS:

https://github.com/NixOS/nixpkgs/blob/b3d51a0365f6695e7dd5cdf3e180604530ed33b4/pkgs/by-name/we/wesnoth/package.nix#L125-L131
