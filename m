From: "NullString1" <NullString1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: fix missing android dependencies and objection agent
Date: Sun, 22 Mar 2026 19:52:40 +0000
Message-ID: <498541.rc2971995597@nixpkgs.nixlore.dev>
In-Reply-To: <498541.rc2970029610@nixpkgs.nixlore.dev>
References: <498541@nixpkgs.nixlore.dev> <498541.rc2970029610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498541#discussion_r2971995597
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -48,6 +131,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    if [ -d "$BUILD_TOOLS_PATH" ]; then
> +      LATEST_BUILD_TOOLS=$(ls -d "$BUILD_TOOLS_PATH"/* 2>/dev/null | sort -V | tail -1)
> +      [ -n "$LATEST_BUILD_TOOLS" ] && ln -s "$LATEST_BUILD_TOOLS/zipalign" "$out/bin-wrapped/zipalign" 2>/dev/null || true
> +    fi
> +
> +    wrapProgram $out/bin/objection \
> +      --prefix PATH : "$out/bin-wrapped:${
> +        lib.makeBinPath [

Unpropagated now
