From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:57:57 +0000
Message-ID: <581925.rc4531048206@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528252828@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528252828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531048206
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/package.nix b/pkgs/by-name/tr/trios/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    # the builder joins its own arguments to this string with a backslash-newline,
> +    # so a newline here would start a second shell command.
> +    lib.optionalString (starsectorPath != null) " --set-default STARSECTOR_DIR ${starsectorPath}"
> +  }";
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/applications"
> +    cat > "$out/share/applications/trios.desktop" <<EOF

Switched to `desktopItems` + `makeDesktopItem` with `copyDesktopItems` in `nativeBuildInputs`; the ~15 line heredoc is gone. `desktop-file-validate` exits 0 and the rest of `$out` is unchanged: file list with sizes, and the `.desktop` file itself, compared against the previous build.

Two diffs worth naming: `makeDesktopItem` emits `Categories=Game` without the trailing `;` the hand-written file had, and it adds `Version=1.5`. `starsector` uses `categories = [ "Game" ]` the same way, so this matches the neighbouring package, but say the word if you would rather I force the semicolon.
