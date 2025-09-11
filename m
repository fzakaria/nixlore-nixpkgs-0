From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Thu, 11 Sep 2025 11:50:46 +0000
Message-ID: <441127.r3211029360@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#pullrequestreview-3211029360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wasn't able to convince nixpkgs-review-gha to review this; as the eval report is empty and passing `-p ocamlPackages` didn't seem to work (maybe it conflicts with other CLI flags passed by the workflow?)

However, I did get nixpkgs-review-gha to _build_ the four new packages manually using `nix build`: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17642911714

```
nix build --keep-going -L \
  github:NixOS/nixpkgs?ref=pull/441127/merge#ocamlPackages.conan \
  github:NixOS/nixpkgs?ref=pull/441127/merge#ocamlPackages.conan-database \
  github:NixOS/nixpkgs?ref=pull/441127/merge#ocamlPackages.conan-lwt \
  github:NixOS/nixpkgs?ref=pull/441127/merge#ocamlPackages.conan-unix
```

...which built successfully on all platforms.

I've not tested the binaries locally. According to the PR checklist, neither has the author. It'd be great if someone familiar with this tool could do so, but I won't block on it.

It'd also be great if someone had suggestions for `description` or `longDescription` of the `-lwt` and `-unix` package variants. Neither myself nor the author were able to suggest any in this thread: https://github.com/NixOS/nixpkgs/pull/441127#discussion_r2329856625 \
...Again, this isn't blocking and can be done in a follow up PR, if anyone has suggestions post-merge.

@vbgl is a committer, so I will let them judge whether to merge now or wait for more feedback.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
