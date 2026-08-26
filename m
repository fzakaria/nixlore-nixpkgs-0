From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549345.rc3864883043@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791984601@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791984601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3864883043
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +      fi
> +      main="$out/Applications/Buzz.app/Contents/MacOS/buzz-desktop"
> +      strings "$main" > buzz-desktop.strings
> +      if grep -Fq 'buzz-desktop-latest/latest.json' buzz-desktop.strings; then
> +        echo "Updater endpoint remains embedded" >&2
> +        exit 1
> +      fi
> +      if grep -Eq '/nix/var/nix/builds/|/private/tmp/nix-build-|/tmp/nix-build-' buzz-desktop.strings; then

Agreed; removed the redundant generic build-path check.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
