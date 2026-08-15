From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains.*: move pkgs to by-name
Date: Sat, 15 Aug 2026 16:47:40 +0000
Message-ID: <551369.rc3789797073@nixpkgs.nixlore.dev>
In-Reply-To: <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev> <551369.patch.e76f845b53b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369#discussion_r3789797073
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

When we introduce warnings for the new aliases,[^1] these pre-existing warnings should also be updated to point at the new names.


```diff
- Either switch to 'jetbrains.idea-oss' or 'jetbrains.idea'.
+ Either switch to 'intellij-idea-oss' or 'intellij-idea'.
```

We shouldn't do that _now_ for the same reason we don't add warnings yet; to avoid giving migration advice that can't be followed on Nixpkgs stable. Maybe we should add a TODO comment now, though?

[^1]: i.e., after 26.11 becomes "stable", or after the renames have been backported to 26.05 for a while.
