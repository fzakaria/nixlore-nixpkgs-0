From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 02:58:54 +0000
Message-ID: <543078.rc4236137708@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234291942@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234291942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4236137708
X-GitHub-Login: booxter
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

The commit message is too clever for no reason, I will rewrite it - and add a comment.

---

The gist is: `ty` sees two copies of the python module (current tree and `$out/...` through `PYTHONPATH` - the latter because python check phase is after install) and then complains:

```
Expected `NspawnMachine`, found `Self@start`
```

because it for some reason mixes the two sources of the same `NspawnMachine` type and doesn't recognize them as the same thing. `--extra-search-path .` takes precedence and makes sure both types are resolved from the same source.

---

Actually now that I explained it, I wonder if I should just set `PYTHONPATH` to include `.` as the very first item, which should give it the preference and will probably be a bit clearer. I'll try that.
