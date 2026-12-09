From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Wed, 09 Dec 2026 00:25:01 +0000
Message-ID: <564975.c7535812690@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#issuecomment-7535812690
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For context: the desktop app I split out of this PR is now up as a draft, built from source: #599573 (`theme-forge-nebular-fusion: init at 0.8.0`).
> > It depends on this PR. Its sidecar and payloads come from the three packages added here, so until this one merges, #599573 also shows these four commits. Only its last commit belongs to it. No action needed here; I'll rebase it onto `master` once this PR lands.
> 
> So... why exactly have you put it out of this pr?

Mostly to keep this one reviewable and mergeable on its own. When you reviewed it, Nebular Fusion was still a repackaged prebuilt app bundle. Doing it properly meant a Rust/Tauri source build with vendored Cargo dependencies, a frontend build and Linux GUI dependencies. That's a different builder and a much bigger review than three buildNpmPackage CLIs.

The dependency only goes one way: Nebular Fusion uses these three packages, but they don't need it. So this PR can land as it is, while #599573 gets its own review without holding up the packages you've already approved.
