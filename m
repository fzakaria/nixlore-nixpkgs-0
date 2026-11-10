From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:58:04 +0000
Message-ID: <581925.rc4531049294@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528339394@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528339394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531049294
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    license = lib.licenses.mkLicense {
> +      shortName = "trios-community-1.0";
> +      fullName = "TriOS Community License v1.0";
> +      url = "https://github.com/wispborne/TriOS/blob/${version}/LICENSE.txt";
> +      # Apache-2.0 plus extra conditions on "Extensive Use" (derivatives must
> +      # stay open and may not charge fees), so it is not DFSG-free.
> +      free = false;
> +      redistributable = true;

Good catch on the inconsistency, but it was in my wording rather than the licence fields. Both the comment and the PR description are corrected.

The licence defines "TriOS Source" as "any source code, binaries, or documentation distributed by the TriOS project" and applies Apache-2.0 to it. The extra conditions attach only to "Extensive Use", meaning cloning, forking or copying complete features in order to offer a competing or replacement system. Building and caching a package isn't that, so redistribution is permitted and `redistributable = true` holds. `free = false` still stands because the Extensive-Use terms are not DFSG-free.

On the two jars my earlier wording was wrong on both counts. `JpsAtHome.jar` was added by the TriOS author (`1f2b61a9`, Oct 2024) and is a single `Main.class` wrapping `com.sun.tools.attach`. It is the project's own work, just never published as source, rather than third-party code with unclear terms. `TriOS-Companion-Mod.jar` contains only `wisp/trios` classes and its source is in the repository at `TriOS-Companion-Mod/src/wisp/trios/`. No Starsector code is bundled; the game's API jars are only needed to compile it.

`sourceProvenance = [fromSource binaryBytecode]` stays because neither can be rebuilt here. The companion mod's classpath needs six jars from the game install (`starfarer.api.jar`, `starfarer_obf.jar`, `log4j-1.2.9.jar`, `lwjgl.jar`, `lwjgl_util.jar`, `json.jar`) plus `lw_Console.jar` from the third-party Console Commands mod, which isn't in nixpkgs at all. `starsector` is plain `lib.licenses.unfree`, so making the game a build input would cost more in caching than rebuilding two jars saves, and shipping upstream's own artifacts is the better trade.
