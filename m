From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Sun, 04 Jan 2026 05:19:14 +0000
Message-ID: <470901.rc2659380108@nixpkgs.nixlore.dev>
In-Reply-To: <470901.rc2658833034@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev> <470901.rc2658833034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#discussion_r2659380108
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix

This was related to my earlier hypothesis that package.el somehow conflicted with elpaca it would cause some breakage, I now discovered it doesn't. Elpaca will load its packages after Package.el (including those installed via Nix) and simply override it (the symbols will come from the elpaca version and not the one via package.el or nix)

My comment before can thus be disregarded.
