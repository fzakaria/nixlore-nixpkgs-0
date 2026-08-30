From: "LocNguyenHuu" <LocNguyenHuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rockxy: init at 0.36.0+53
Date: Sun, 30 Aug 2026 07:43:56 +0000
Message-ID: <556901.c5467452434@nixpkgs.nixlore.dev>
In-Reply-To: <556901@nixpkgs.nixlore.dev>
References: <556901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556901#issuecomment-5467452434
X-GitHub-Login: LocNguyenHuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thunze

https://github.com/user-attachments/assets/8dd9dff7-6c3b-45ff-8b8c-afb699d76440

Thank you for calling this out. You were right to question the original validation statement. At the time, I had validated the upstream artifact directly, but I had not built the Nix derivation itself. That was insufficient, and I submitted the PR too early.

I maintain Rockxy upstream and opened this package to support Rockxy users who use Nix and nix-darwin. Nix was not previously part of my own local workflow, but I have now set up a persistent multi-user Nix environment on an Apple Silicon host, and I intend to use it to test and maintain future package updates.

The first actual local build exposed an issue that the artifact-only checks had missed: Rockxy's DMG is APFS-formatted, so `undmg` could not unpack it. I fixed that in commit `3719a9474a45` using nixpkgs's established `_7zz` pattern for APFS disk images, while preserving symlinks and excluding Apple extended-attribute streams that could invalidate the signed bundle.

I then validated the current PR head on `aarch64-darwin`:

- Nix 2.35.2, multi-user installation, with daemon sandboxing enabled
- `nix-build . -A rockxy --arg config '{ allowUnfree = true; }' --no-out-link` passed
- a forced rebuild with `--check` passed
- `versionCheckHook` verified `0.36.0+53`
- `nixpkgs-review pr 556901 -p rockxy --systems aarch64-darwin --extra-nixpkgs-config '{ allowUnfree = true; }'` passed with one package built: `rockxy`
- the app in the Nix store passed strict code-signature verification
- Gatekeeper reported `accepted` with `source=Notarized Developer ID`
- the GUI app launched successfully from its exact `/nix/store/.../Applications/Rockxy.app` path; I did not enable the proxy during this smoke test

I have also updated the PR description and checklist to reflect the actual validation rather than the earlier artifact-only checks.

Thank you again for pointing out the gap.
