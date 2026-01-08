From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metasploit: 6.4.53 -> 6.4.106
Date: Thu, 08 Jan 2026 17:55:15 +0000
Message-ID: <478152.rc2673323864@nixpkgs.nixlore.dev>
In-Reply-To: <478152.patch.5a94f6b14b8a@nixpkgs.nixlore.dev>
References: <478152@nixpkgs.nixlore.dev> <478152.patch.5a94f6b14b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478152#discussion_r2673323864
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
> @@ -37,6 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Patch the boot script to disable bootsnap.
> +    # Bootsnap tries to write cache files to the frozen /nix/store, causing a crash on startup.
> +    sed -i '/bootsnap\/setup/d' config/boot.rb
> +
> +    # Remove the strict version check for ActionView.
> +    # Metasploit upstream enforces a specific patch version (e.g., 7.2.2.2), but our bundler
> +    # environment may resolve to a newer, compatible version (e.g., 7.2.3), causing the app to raise an exception.
> +    sed -i "/ActionView::VERSION::STRING == '7.2.2.2'/d" config/application.rb

The sed pattern uses a hardcoded version string '7.2.2.2' to remove the ActionView version check. If the upstream version changes in the future (e.g., to '7.2.3.1'), this pattern won't match and the version check will remain, potentially causing the same issue. Consider using a more flexible pattern that matches any version string in this check, such as: `sed -i "/ActionView::VERSION::STRING == /d" config/application.rb` to make the patch more maintainable across version updates.
```suggestion
    sed -i "/ActionView::VERSION::STRING == /d" config/application.rb
```
