From: "9Prestidigitator" <9Prestidigitator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 12 Oct 2026 02:14:51 +0000
Message-ID: <571548.c6116544976@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#issuecomment-6116544976
X-GitHub-Login: 9Prestidigitator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review!
I’ve addressed the suggestions and squashed the package changes into one commit.
- Moved the platform downloads into `passthru.sources` and added an updater for all three hashes.
- Removed the redundant description wording and added `dontStrip = true`.
- Replaced the manual `patchelf` hook with `appendRunpaths`, reusing `buildInputs`. I used this instead of `runtimeDependencies` because the latter only adds paths to executables with `PT_INTERP`; the plugin shared libraries also need those paths.
- Applied the `xar -xf … -C …` extraction fix.
- Investigated preset discovery: upstream’s binaries don’t search the Nix store. Added `tone3000-install-presets` to copy the bundled presets into the user preset directory without overwriting existing files, and documented its use. Open to a better solution or removing this and documenting manual installation.

`nixpkgs-review` now passes on both x86_64-linux and aarch64-darwin for `de1f8934ce23`. I ran the Darwin review on an Apple Silicon Mac. This confirms the build/install checks. I also tested functionality such as
- input and output
- loading tones through the built in explorer
- pitchshifter and other builtin settings
on a Macbook M5 Pro.

Thanks for opening an issue on the tone-3000 email, I sent a private email to their support team as well.

  macOS nixpkgs-review report
Command:
  ```console
  nix run nixpkgs#nixpkgs-review -- pr 571548 --package tone3000-bin --systems aarch64-darwin --no-shell --print-result
  ```
  Commit: `de1f8934ce23598f28f7065b98cf2edecf21cf99`

  ### aarch64-darwin

  ✅ 1 package built:
  - `tone3000-bin`
