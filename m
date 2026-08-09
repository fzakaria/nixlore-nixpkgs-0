From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 09 Aug 2026 11:03:11 +0000
Message-ID: <538223.rc3743549347@nixpkgs.nixlore.dev>
In-Reply-To: <538223.rc3743103645@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.rc3743103645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3743549347
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix

As I said, `unarr` *should not* be installed to any output at all. It's already statically linked into `NanoBoyAdvance`, no need to have it as something that other packages can also use.

This is why I recommended doing the following:
```nix
  postPatch = ''
    # don’t install unarr library to the package output
    substituteInPlace thirdparty/CMakeLists.txt \
      --replace-fail 'add_subdirectory(unarr-1.1.1-patch)' 'add_subdirectory(unarr-1.1.1-patch EXCLUDE_FROM_ALL)'
  '';
```

@lukas-sgx can you give a reason why you did `rm -rf $out/include $out/lib` instead of what I recommended.
If you have a good reason, then OK, you can keep it, but please explain.
