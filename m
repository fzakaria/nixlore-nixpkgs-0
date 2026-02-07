From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 07 Feb 2026 22:18:03 +0000
Message-ID: <486412.c3865635325@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3865635325
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent the last hour trying to figure out how to make a separate derivation for frontend (like the one in [gui-for-singbox.nix](https://github.com/NixOS/nixpkgs/blob/b7908b54f648ee0593500088cc6d595b37447832/pkgs/by-name/gu/gui-for-singbox/package.nix)).

My conclusion is that since inside of spotiflac, the folder containing the bindings to bridge functions between frontend and backend (usually named `wailsjs/`) is not pre-generated. This differs from the situation in [gui-for-singbox](https://github.com/GUI-for-Cores/GUI.for.SingBox/tree/02d50fb5176ebd2384a320dd5f6fa835320705df/frontend/src/bridge/wailsjs). To generate it, we need to run `wails generate module`. However this generates a recursive problem since `wails` command relies on go modules which are not available inside of `pnpmFetchDeps`.
