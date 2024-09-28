From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 28 Sep 2024 18:50:45 +0000
Message-ID: <341215.rc1779735008@nixpkgs.nixlore.dev>
In-Reply-To: <341215.patch.925a8f3f1471@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.patch.925a8f3f1471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1779735008
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch b/pkgs/by-name/qu/qubes-core-qubesdb/0001-fix-cmd-name-parsing.patch
> @@ -0,0 +1,36 @@
> [...]
> +-    if ((cmd_argv0=strchr(argv[0], '-'))) {
> ++    char *cmd_argv0_tmp;
> ++
> ++    // qubesdb-cmd tries to parse first argument by removing part before first -, and then taking the rest
> ++    // in QubesOS that works well: /bin/qubesdb-read => read, however in nixos, path before can contain a -:
> ++    // /nix/store/aaaaaa-qubesdb/qubesdb-read => qubesdb/qubesdb-read, which is not a valid qubesdb command.
> ++    // Fix it by first taking a filename (=removing all components ending in /) of a path.
> ++    cmd_argv0 = argv[0];

TODO: replace with basename() call, and submit this patch upstream
