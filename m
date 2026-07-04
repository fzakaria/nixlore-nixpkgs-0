From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sat, 04 Jul 2026 13:14:22 +0000
Message-ID: <491344.c4882122531@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-4882122531
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I look at the diff, I'd like to make you aware of some parallel and/or related work:

1. You opened https://github.com/Nexus-Mods/Vortex/issues/21463 - is that still relevant? is it resolved (and can be closed) or still unresolved?
2. Re flatpak `generated-sourced`, see https://github.com/Nexus-Mods/Vortex/pull/23517 for the pnpm migration
3. A few weeks back I drafted a Vortex package [here](https://github.com/MattSturgeon/Vortex/tree/nix-package). Maybe you're interested in looking over it and/or comparing notes?

Points 2 & 3 also have some TODOs/discussion around some potential blockers in the upstream build pipeline. In particular, the flatpak generated-sources has not been ported to their pnpm build system yet, and their build system also has some "impure" and "unlocked" network steps.

---

Also, I don't remember whether we discussed requirements for including Vortex in Nixpkgs, yet. I'd feel a little uncomfortable about having a Nixpkgs package before the upstream Vortex team consider Vortex to be "usable" on Linux. IIUC, the Windows build of Vortex running under wine or proton will be more useful to most users still than the native linux build of Vortex, until they begin adding features like wine/proton integration (like they had in NexusMods.App), xdg-portals integration, etc.

Should we consider this a draft until then? Or is the Linux build more feature-complete than I remember? Perhaps it'd make sense to maintain the package separately from Nixpkgs for a while (in a dedicated flake)?

Even if we do land this in Nixpkgs early, we should come up with a way to inform users that Vortex's Linux version is considered pre-alpha. Maybe via `meta.problems`?
