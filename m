From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.16.0 -> 0.16.2
Date: Tue, 19 Aug 2025 14:59:50 +0000
Message-ID: <434907.rc2285550071@nixpkgs.nixlore.dev>
In-Reply-To: <434907.patch.62c8276ad3d4@nixpkgs.nixlore.dev>
References: <434907@nixpkgs.nixlore.dev> <434907.patch.62c8276ad3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434907#discussion_r2285550071
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -119,6 +107,8 @@ rustPlatform.buildRustPackage rec {
>        --set JAVA_HOME "${slimevr-server.passthru.java.home}" \
>        --set JAVA_TOOL_OPTIONS "${slimevr-server.passthru.javaOptions}" \
>        --add-flags "--launch-from-path ${slimevr-server}/share/slimevr"
> +
> +    install -Dm644 -t $out/lib/udev/rules.d/ gui/src-tauri/69-slimevr-devices.rules

This should go in postInstall and then [udevCheckHook](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/udevCheckHook.section.md) can be added.
