From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: build from source
Date: Sat, 04 Apr 2026 08:54:27 +0000
Message-ID: <506430.rc3035360482@nixpkgs.nixlore.dev>
In-Reply-To: <506430.rc3035359042@nixpkgs.nixlore.dev>
References: <506430@nixpkgs.nixlore.dev> <506430.rc3035359042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506430#discussion_r3035360482
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
> @@ -1,30 +1,186 @@
> [...]
> +    ${infoPlist finalAttrs.version}
> +    PLIST
> +
> +    # Splice CFBundleVersion from the Xcode project so it stays in sync
> +    # automatically when nix-update-script bumps the tag
> +    bundleVersion=$(sed -n 's/.*CURRENT_PROJECT_VERSION = \([0-9]*\);/\1/p' \
> +      Itsycal.xcodeproj/project.pbxproj | head -1)
> +    sed -i "s|</dict>|<key>CFBundleVersion</key><string>$bundleVersion</string></dict>|" \

Ah right, I was re-using this comment review https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3006745704
