From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Thu, 14 Aug 2025 12:29:37 +0000
Message-ID: <433639.rc2276494564@nixpkgs.nixlore.dev>
In-Reply-To: <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.patch.44d00e69a952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2276494564
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postPatch = ''
> +    patchShebangs scripts/trace.pl scripts/ctags.sh scripts/sparse.py
> +  '';
> +
> +  mesonFlags = [
> +    "-Ddocs=disabled"
> +    "-Dlibnvme=disabled"
> +    "-Dprofiling=false"

Some people might want to enable these features and it's better to make that an overridable option (if that shouldn't be done, then explain why with a comment). To make this easier you can use the `lib.strings.meson{Bool,Enable,Option}` functions to form those flags programatically.

```suggestion
    (lib.strings.mesonEnable "docs" enableDocs)
    (lib.strings.mesonEnable "libnvme" withLibnvme)
    # e.g. Only useful for debugging
    (lib.strings.mesonBool "profiling" false)
```
