From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 13:58:39 +0000
Message-ID: <438906.c3240164997@nixpkgs.nixlore.dev>
In-Reply-To: <438906@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#issuecomment-3240164997
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is that btw? Are they not built on hydra and why?

This happened in https://github.com/NixOS/nixpkgs/pull/377508.
We decided to exclude regular vim plugins from hydra for two main reasons:
1. Having them built by Hydra made any change in `neovim` (or any related package on which all plugins depend) spawn numerous rebuilds.
2. They are extremely light to "build" (~simply fetching a github repo)
