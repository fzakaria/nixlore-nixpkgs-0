From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome{38,40,41,42,43,44,45,46,47}Extensions: drop
Date: Sun, 04 Oct 2026 12:57:09 +0000
Message-ID: <567532.c5980171792@nixpkgs.nixlore.dev>
In-Reply-To: <567532@nixpkgs.nixlore.dev>
References: <567532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567532#issuecomment-5980171792
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understood from personal interactions with @jtojnar, it was never really the plan to support extensions for anything older than the last 3 GNOME versions in the first place, just like we generally only support one or at most a few versions of other packages. In this specific case, while we only support one version of GNOME at one nixpkgs revision, keeping extensions for a few gnome-shell versions around in `gnomeExtensions` can be useful, e.g. in cases where an extension would just need to update `shell-version` in `metadata.json` to support later versions of GNOME but otherwise works just fine. But I'd consider supporting GNOME 42 (shipped by Ubuntu 22.04) firmly out of scope.

If you really need to use extensions for GNOME 42, you are free to use `gnome42Extensions` from older revisions of nixpkgs (e.g. `nixos-26.05`). Alternatively, it should also be fairly simple to package them yourself using `gnomeExtensions.buildShellExtension` on unstable. This is probably preferable for extensions that have runtime dependencies (e.g. added via overrides in nixpkgs) and you want to avoid pulling in outdated versions of these dependencies.
