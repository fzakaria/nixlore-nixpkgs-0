From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 02:03:25 +0000
Message-ID: <453372.c3440425174@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3440425174
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Documenting steps to reproduce here since Mozilla folks may want to try it out themselves and may not know all intricacies of Nix)

---

To reproduce it on a MacOS machine, the following steps should be taken:

1. Install "Nix : the package manager": https://nixos.org/download/ The installer will walk you through the process, including creating a new volume for Nix store (storage for Nix built packages). It will require sudo access to complete.

2. Open a new terminal and confirm `nix` command is available.

3. `gh clone nixos/nixpkgs`
4. `gh pr checkout 454842` (it's another fix that is needed for successful `firefox` build right now)
5. `nix-build . -A firefox`

The last command will produce a `result` symbolic link pointing to the built package. You can now run the built app as: `open ./result/Applications/Firefox.app`. (Make sure you close any previous Firefox instances before that.) To reproduce the issue, try to open `github.com` in the newly opened app.

---

You can also try `nix-build . -A firefox-unwrapped` which is an "unwrapped" version of firefox - the wrapped version substitutes the `firefox` binary with a shell script that sets some useful variables.

In case it helps, you can find the build logic for the package here: https://github.com/NixOS/nixpkgs/blob/d792a6e0cd4ba35c90ea787b717d72410f56dc40/pkgs/build-support/build-mozilla-mach/default.nix

@tnikkel FYI
