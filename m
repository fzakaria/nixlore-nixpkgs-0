From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openlogi: 0.6.25 -> 0.8.14
Date: Fri, 16 Oct 2026 16:55:54 +0000
Message-ID: <573733.rc4297126305@nixpkgs.nixlore.dev>
In-Reply-To: <573733.rc4277361120@nixpkgs.nixlore.dev>
References: <573733@nixpkgs.nixlore.dev> <573733.rc4277361120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733#discussion_r4297126305
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -109,60 +135,88 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> 
> -    # The plist ships a 0.0.0 version sentinel (xtask stamps it at bundle
> -    # time); stamp the package version instead.
> -    substituteInPlace "$helper/Contents/Info.plist" \
> -      --replace-fail "<string>0.0.0</string>" "<string>${finalAttrs.version}</string>"
> +    # Bundled launch agent, registered through SMAppService.
> +    mkdir -p "$app/Contents/Library/LaunchAgents"
> +    cat > "$app/Contents/Library/LaunchAgents/org.openlogi.agent.service.plist" <<'EOF'

the launch-agent plist is now its own file next to package.nix, in commit ce1ffaa
