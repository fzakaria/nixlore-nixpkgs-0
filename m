From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:18 +0000
Message-ID: <549345.rc3864883001@nixpkgs.nixlore.dev>
In-Reply-To: <549345.rc3791989349@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev> <549345.rc3791989349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#discussion_r3864883001
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-desktop/package.nix b/pkgs/by-name/bu/buzz-desktop/package.nix
> @@ -0,0 +1,345 @@
> [...]
> +
> +      otool -L "$main" > buzz-desktop-libraries
> +      grep -Fq '/usr/lib/libiconv.2.dylib' buzz-desktop-libraries
> +      sed '1d' buzz-desktop-libraries > buzz-desktop-dependencies
> +      if grep -Fq '/nix/store/' buzz-desktop-dependencies; then
> +        echo "Nix store library remains linked" >&2
> +        exit 1
> +      fi

Agreed; the extra dylib rejection and rewrite were not justified, so both were removed. The final bundle uses system frameworks plus Nixpkgs `libiconv`, and `codesign --verify --deep --strict` passes.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
