From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.2.1 -> 5.2.2, support darwin
Date: Sat, 13 Jun 2026 06:22:24 +0000
Message-ID: <531249.rc3407537976@nixpkgs.nixlore.dev>
In-Reply-To: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev> <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249#discussion_r3407537976
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -50,50 +55,64 @@ let
> [...]
> +        if stdenv.hostPlatform.isDarwin then
> +          ''
> +            runHook preInstall
> +
> +            mkdir -p $out/Applications $out/bin
> +            cp -R Charles.app $out/Applications/
> +
> +            makeWrapper "$out/Applications/Charles.app/Contents/MacOS/Charles" "$out/bin/${mainProgram}"

The darwin install phase assumes the DMG always contains `Charles.app` with that exact name and internal path. If older/newer DMGs differ (e.g., app bundle name changes), this derivation will fail. Consider making the app bundle name/path configurable via `srcData` (e.g., `srcData.appBundleName` / `srcData.appExePath`) and using that in the copy/wrapper steps.
