From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.7.1 -> 3.7.3
Date: Sat, 01 Aug 2026 08:50:20 +0000
Message-ID: <545718.rc3695275261@nixpkgs.nixlore.dev>
In-Reply-To: <545718.patch.4afb4e6743bf@nixpkgs.nixlore.dev>
References: <545718@nixpkgs.nixlore.dev> <545718.patch.4afb4e6743bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545718#discussion_r3695275261
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -70,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
>        "-X 'github.com/siyuan-note/siyuan/kernel/util.Mode=prod'"
>      ];
>      tags = [ "fts5" ];
> +
> +    # filepath.ToSlash does not convert Windows path separators on Unix.
> +    checkFlags = [ "-skip=TestSyObjectBase/windows_backslash" ];

`go test -skip` takes a regexp, so an unanchored pattern can accidentally match and skip additional tests/subtests if new ones get added with similar names. Anchoring to `^…$` makes the skip narrowly targeted and preserves as much test coverage as possible.
