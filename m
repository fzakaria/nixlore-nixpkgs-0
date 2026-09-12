From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Sat, 12 Sep 2026 14:32:13 +0000
Message-ID: <559250.rc3996509266@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3996509266
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/package.nix b/pkgs/by-name/mo/mojo-bin/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    unzip
> +  ];
> +
> +  buildInputs = [
> +    libbsd
> +    # Upstream LLDB links to the non-wide ncurses, panel, and terminfo ABI.
> +    libtinfo
> +    stdenv.cc.cc.lib

Similarly, libbsd and libtinfo are only needed for Linux.

```suggestion
    stdenv.cc.cc.lib
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    libbsd
    # Upstream LLDB links to the non-wide ncurses, panel, and terminfo ABI.
    libtinfo
```
