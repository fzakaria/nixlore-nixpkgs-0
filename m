From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 12:08:15 +0000
Message-ID: <527095.rc3341031701@nixpkgs.nixlore.dev>
In-Reply-To: <527095.rc3340907084@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.rc3340907084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3341031701
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch b/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -105,8 +105,8 @@
> +     else:  # cuda
> +         include_dirs = [str((platform_home / 'include').resolve())]
> +         library_dirs = [
> +-            str((platform_home / 'lib64').resolve()),
> +-            str((platform_home / 'lib64/stubs').resolve()),
> ++            str((platform_home / 'lib').resolve()),
> ++            str((platform_home / 'lib/stubs').resolve()),

Tried to remove these two lines and the compile commands no longer contain any -L entries, and ld can't find -lcuda or -lcudart.
