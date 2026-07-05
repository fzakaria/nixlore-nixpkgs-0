From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] ci: update pinned
Date: Sun, 05 Jul 2026 15:40:36 +0000
Message-ID: <538699.c4886596194@nixpkgs.nixlore.dev>
In-Reply-To: <538699@nixpkgs.nixlore.dev>
References: <538699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538699#issuecomment-4886596194
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build --dry-run nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A tarball
```

Is [failing](https://github.com/NixOS/nixpkgs/actions/runs/28745338739/job/85235186988?pr=538699#step:11:204). Here we build the release tarball using the pinned Nixpkgs:
https://github.com/NixOS/nixpkgs/blob/eafe34b34ff1b7e9b1ad75e8d90be4f71cda78b7/ci/default.nix#L78-L89

26.05 is still using packages in its release tarball that are removed in the new nixpkgs pin. IIUC, that's because https://github.com/NixOS/nixpkgs/pull/536372 is not backported, however based on the discussion in that PR, that was a deliberate decision.

cc @philiptaron @xokdvium 

---

Do we need to [revert](https://github.com/NixOS/nixpkgs/pull/538708) the ci/pinned bump on master until it is backport-able?
