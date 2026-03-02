From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3.pkgs.zarr: 3.1.1 -> 3.1.5
Date: Mon, 02 Mar 2026 15:32:08 +0000
Message-ID: <492477.c3985106882@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477#issuecomment-3985106882
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I ran:

```
basename -a $(dirname $(git grep -l zarr, pkgs/development/)) | awk '{printf "python3.pkgs."; print $0}' | rust-parallel nix build -Lf. --cores 0 --max-jobs 1
```

And:

```
basename -a $(dirname $(git grep -l zarr, pkgs/development/)) | awk '{printf "python3.pkgs."; print $0}' | rust-parallel nix build -Lf. --argstr system aarch64-darwin --cores 0 --max-jobs 1
```

And haven't seen any failures related to zarr, that didn't exist before, so I'd like to merge this. Running a `nixpkgs-review` is too expensive.
