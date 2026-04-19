From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skills-ref: init at 0.1.0-unstable-2026-02-15
Date: Sun, 19 Apr 2026 20:43:08 +0000
Message-ID: <481655.rc3107479148@nixpkgs.nixlore.dev>
In-Reply-To: <481655.patch.4e3dc8d75c33@nixpkgs.nixlore.dev>
References: <481655@nixpkgs.nixlore.dev> <481655.patch.4e3dc8d75c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481655#discussion_r3107479148
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skills-ref/package.nix b/pkgs/by-name/sk/skills-ref/package.nix

Wait a second... this is a library, not an application, right?

If so, this should be a new python module in `pkgs/development/python-modules` (and added to `pkgs/top-level/python-packages.nix`). This file should then just be `{ python3Packages }: with python3Packages; toPythonApplication skills-ref`.

P.S. I believe in either case, `propagatedBuildInputs` should be switched to `dependencies`.
