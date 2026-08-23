From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Sun, 23 Aug 2026 23:12:28 +0000
Message-ID: <542371.rc3839853369@nixpkgs.nixlore.dev>
In-Reply-To: <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3839853369
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -69,10 +109,83 @@ let
> [...]
> +    }:
> +    ''
> +      actool \
> +        --compile "${destDir}" \
> +        --platform macosx \
> +        --minimum-deployment-target 14.0 \
> +        ${lib.optionalString (appIcon != null) "--app-icon ${appIcon}"} \
> +        --output-partial-info-plist /dev/null \

This drops upstream plist keys, including `NSAppleEventsUsageDescription`. I'd keep the upstream plist as the source of truth and merge the `actool` output into it:

```bash
cp "Stats/Supporting Files/Info.plist" "$appInfo"
# substitute the Xcode build variables here
actool ... --output-partial-info-plist "$assetInfo" ...
${lib.getExe' re-plistbuddy "PlistBuddy"} -c "Merge $assetInfo" "$appInfo"
${lib.getExe' re-plistbuddy "PlistBuddy"} -c 'Delete :SMPrivilegedExecutables' "$appInfo"
```
