From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: fix build
Date: Fri, 10 Oct 2025 23:40:04 +0000
Message-ID: <450785.rc2422272814@nixpkgs.nixlore.dev>
In-Reply-To: <450785.patch.382a7ee7ade5@nixpkgs.nixlore.dev>
References: <450785@nixpkgs.nixlore.dev> <450785.patch.382a7ee7ade5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450785#discussion_r2422272814
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glyr/package.nix b/pkgs/by-name/gl/glyr/package.nix
> @@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1miwbqzkhg0v3zysrwh60pj9sv6ci4lzq2vq2hhc6pc6hdyh8xyr";
>    };
>  
> +  # https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=51addb56510c82d88ebac65d9ca4c8ca8e005693
> +  patches = [ ./glyr-1.0.10-curl.patch ];

In case of patches available elsewhere you should use `fetchpatch`, see https://github.com/NixOS/nixpkgs/blob/7102474911ada02bb60795528c1b1c9909e9574e/pkgs/README.md#fetching-patches
```suggestion
  patches = [
    (fetchpatch {
      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-libs/glyr/files/glyr-1.0.10-curl.patch?id=51addb56510c82d88ebac65d9ca4c8ca8e005693";
      hash = "sha256-mRB0R04CWD+DFkjo5wfvFveUb98+gDAgxWTnrV0K1vk=";
    })
  ];
```
