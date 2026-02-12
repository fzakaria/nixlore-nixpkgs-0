From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Thu, 12 Feb 2026 00:44:00 +0000
Message-ID: <468728.rc2796230258@nixpkgs.nixlore.dev>
In-Reply-To: <468728.rc2793392476@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.rc2793392476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2796230258
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +let
> +  # Follow upstream
> +  # https://github.com/Stremio/stremio-linux-shell/blob/v1.0.0-beta.13/flatpak/com.stremio.Stremio.Devel.json#L150
> +  cefPinned = cef-binary.override {
> +    version = "138.0.21";
> +    gitRevision = "54811fe";
> +    chromiumVersion = "138.0.7204.101";

IIUC, CEF and cef-rs (Rust bindings) versions have to match, otherwise we break the bindings. More specifically, it seems that [CEF version must be ≤ cef-rs version](https://github.com/Stremio/cef-rs/blob/e66a73c60e2192043b9fd70adfe5e8a53f6db0f9/download-cef/src/lib.rs#L112).

Now I guess we could do one of two things on our end:

- Pin cef-binary to a version low enough to be compatible with the cef-rs version specified in `Cargo.lock`.
  - This is what I see being done in all packages currently facing this issue, e.g. `linux-wallpaperengine`, `jcef`, `bolt-launcher`, `obs-studio` (although OBS seems to pull from their own mirror)
  - But of course, this has the disadvantage that we would need to pin CEF (and thus chromium), potentially leaving it at an outdated or vulnerable version.
- Update cef-rs to a version high enough to be compatible with the current version of CEF provided by cef-binary.
  - I gave this a quick shot but the necessary code changes seemed non-trivial at first glance. I can give it another try when I find the time, but depending on the complexity of the required patch, I'm not sure it would be a good idea to maintain that in nixpkgs.
  - This also has the disadvantage that updates to cef-binary could (silently) break the affected package.

Ideally, of course, upstream would simply update cef-rs on their end. See upstream issue https://github.com/Stremio/stremio-linux-shell/issues/41.
