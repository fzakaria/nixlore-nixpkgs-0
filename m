From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:52:30 +0000
Message-ID: <457521.rc2483849850@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483821830@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483821830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483849850
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

> (I would think that, as a user, being able to locate Emacs packages at search.nixos.org is desirable, to say the least).

I very much agree.

Also, remember: Removing it essentially opts out of *ever* evaluating `emacsPackages` in CI. It's unlikely that these packages will be built by hydra, OK. Currently this also means they are not tested by GHA Eval. But my goal is to change that in the future. And for that to work, there needs to be something that can be recursed into - `emacsPackages`.

Again, all other major package sets have this. There is no point in making emacs differ here.
