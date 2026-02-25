From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Wed, 25 Feb 2026 22:40:08 +0000
Message-ID: <466611.rc2855866696@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2854494371@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2854494371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2855866696
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix

Isn't this circular? deps.json is generated from an impure build of the derivation after all, so `mitmCache.updateScript` would go `deps.json -> derivation -> deps.json`.

Moving the source of truth to deps.json would also bury it in between a lot of noise, whereas currently it's more prominent (highlighting that all except these two dependencies can be pinned automatically).
