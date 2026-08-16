From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Sun, 16 Aug 2026 17:32:44 +0000
Message-ID: <551369.rc3792362441@nixpkgs.nixlore.dev>
In-Reply-To: <551369.rc3789797073@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.rc3789797073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3792362441
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -1,128 +1,72 @@
> [...]
> +  rust-rover = rust-rover; # Added 2026-08-15
> +  webstorm = webstorm; # Added 2026-08-15
>  
>    # Deprecated products and aliases.
> -
>    aqua = throw "jetbrains.aqua: Aqua has been removed as it has been discontinued by JetBrains";
> -
>    idea-community = throw "jetbrains.idea-community: IntelliJ IDEA Community has been removed as it has been discontinued by JetBrains. Either switch to 'jetbrains.idea-oss' or 'jetbrains.idea'. See: https://blog.jetbrains.com/idea/2025/07/intellij-idea-unified-distribution-plan/";

> The new names are the new canonical ones and will work from that point on.

That's true on unstable (26.11), but not on stable (26.05).

IIUC, the reason we avoid introducing migration warnings straight away are mostly aligned with the reason we gate some other warnings behind `oldestSupportedReleaseIsAtLeast 2611`; we ideally want to avoid instructing users to do something that doesn't work on _all_ supported versions.

Sometimes that's not possible, because breaking changes from stable->unstable are too extreme. But it should always be a consideration.

The second reason we wait a while is to allow other people's pinned revisions of a rolling Nixpkgs channel to catch up; we don't want users using third-party modules or multiple pinned Nixpkgs revisions to have a warning they can address on part of their system but which would break other parts of their system still using older pins.

Based on this interpretation, I believe we should update the pre-existing warnings to the new canonical names _only_ once the new names become available in all supported versions (either via backport or waiting for release cycles).
