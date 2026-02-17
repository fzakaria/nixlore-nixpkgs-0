From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 17:24:21 +0000
Message-ID: <491344.rc2818173214@nixpkgs.nixlore.dev>
In-Reply-To: <491344.r3815268065@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.r3815268065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r2818173214
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vortex.nix b/nixos/modules/programs/vortex.nix

I'm not convinced a NixOS module is warranted here. The functionality is _essentially_ limited to installing the package, which is not enough justification for a module.

IIUC, URL-handler registration should already be handled by a properly defined desktop entry.

There may be some value in exposing options like `dataDir`, `downloadsDir`, or `stagingDir`, but I'm not sure these belong at the system level. These paths are inherently user-scoped and would likely be better handled via Home Manager or application-level configuration.
