From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 17:48:03 +0000
Message-ID: <491344.r3815268065@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#pullrequestreview-3815268065
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together — this is an impressively thorough initial packaging effort. **I won't review in-detail yet,** let's get the high-level approach down first.

As a maintainer of the now-deprecated `nexusmods-app` package, I've been exploring similar work recently, and it's clear a lot of care went into handling Electron ABI alignment, native Node addons, Yarn workspaces, the NativeAOT FOMOD pipeline, etc.

That said, this derivation currently carries a substantial amount of complexity that may become unnecessary once https://github.com/Nexus-Mods/Vortex/pull/19749 lands upstream.

Vortex will ship a [`generated-sources.json`](https://github.com/Nexus-Mods/Vortex/blob/e9c3d7664f2758d6e884e66e63c346ac18f20b82/flatpak/generated-sources.json), which provides:
- Fully resolved artefact URLs
- Cryptographic hashes
- A flattened dependency closure

Given nixpkgs has the same fixed-output / hash-pinned constraints, it would likely be preferable to:
- Consume `generated-sources.json` via an update script
- Remove `fetchYarnDeps`, merged lockfile logic, and lockfile rewriting
- Reuse upstream dependency resolution instead of regenerating locally
- Replace custom NuGet dependency handling similarly

This would significantly simplify the derivation and reduce long-term maintenance burden, while improving auditability.

I'd recommend considering a refactor along these lines once https://github.com/Nexus-Mods/Vortex/pull/19749 is merged upstream. Alternatively, while this is still a draft, pinning `src` to that PR could allow aligning the dependency model early.

---

Ideally, I'd also like to minimise the required patches. It'd be best if we can land configurable build flags (etc) upstream, as necessary.

---

Aside: we also need to ensure files are formatted correctly to satisfy CI. This can be done by entering the nixpkgs shell and running `treefmt`, or alternatively `nix-shell --run treefmt` from the nixpkgs repo root.
