From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 20:30:01 +0000
Message-ID: <543078.rc4234291942@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.2d3192e5e50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4234291942
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -83,7 +83,7 @@ buildPythonApplication {
>  
>    checkPhase = ''
>      echo -e "\x1b[32m## run ty\x1b[0m"
> -    ty check --error-on-warning test_driver extract-docstrings.py
> +    ty check --extra-search-path . --error-on-warning test_driver extract-docstrings.py

I don't understand this change. The commit message ("nixos/test-driver: prefer source imports [...]") didn't help me grok why we need to make this change.
