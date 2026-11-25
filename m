From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxbar: init at 1.0
Date: Wed, 25 Nov 2026 10:54:09 +0000
Message-ID: <591188.c7160324838@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188#issuecomment-7160324838
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125105409.5QN1YrgMaquItTUPN6Vv_4InVZDxrprGqkSp2C72CQI@z>

> When no user config exists, `get_config_path()` in `src/parser.c` falls back to `/usr/local/share/sxbarc`, but the package installs it as `$out/share/sxbarc`, so the shipped default config isn't loaded. Patching the fallback fixes it (tested):
> 
> ```nix
> postPatch = ''
>   substituteInPlace src/parser.c \
>     --replace-fail '"/usr/local/share/sxbarc"' "\"$out/share/sxbarc\""
> '';
> ```
> 
> Also, `lib.licenses.gpl3` is a deprecated alias; upstream has no "or later" notice, so `gpl3Only`.

Thanks for catching both issues. I've patched the fallback path to use $out/share/sxbarc and changed the license to gpl3Only.
