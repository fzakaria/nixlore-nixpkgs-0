From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-server: init at 2.75.0
Date: Fri, 23 Oct 2026 07:45:30 +0000
Message-ID: <567499.rc4357278781@nixpkgs.nixlore.dev>
In-Reply-To: <567499.patch.00614ea89dfe@nixpkgs.nixlore.dev>
References: <567499@nixpkgs.nixlore.dev> <567499.patch.00614ea89dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567499#discussion_r4357278781
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-server/package.nix b/pkgs/by-name/ze/zennotes-server/package.nix

Could we change `v${finalAttrs.version}";` to `${finalAttrs.src.tag}";`?

Both expressions produce the same URL for the current source. However, using `finalAttrs.src.tag` ties the changelog directly to the tag used to fetch that source. If upstream changes its tag format, updating `src.tag` will also update the changelog URL, keeping both references consistent.
