From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Fri, 04 Sep 2026 10:17:33 +0000
Message-ID: <557438.rc3933036225@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3933036225
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    git
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  # One of the tests that is executed checks path redaction from the logs, and
> +  # expects TMPDIR to be in /tmp. Since nix sets it inside the nix build
> +  # directory, we can not execute those tests without breaking it.
> +  # The upstream PR https://github.com/autobrr/upbrr/pull/431 fixes this.

Use `fetchpatch` on `https://github.com/autobrr/upbrr/commit/9d1bc051a52e1c040ee53b7b76db1662cba2031f.patch` instead (with a comment linking to the PR).
