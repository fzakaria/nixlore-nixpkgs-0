From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sun, 24 Aug 2025 08:15:14 +0000
Message-ID: <436160.rc2296562653@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296562653
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +        };
> +
> +        pyproject = true;
> +
> +        postPatch = ''
> +          substituteInPlace nmcli/_system.py \
> +            --replace-fail "['nmcli']" "['${networkmanager}/bin/nmcli']" \
> +            --replace-fail "'nmcli']" "'${networkmanager}/bin/nmcli']"

I would personally prefer if you match on the entire line

```python
        c = ['sudo', 'nmcli'] if self._use_sudo else ['nmcli']
```

Just so it make a bit more sense to anyone looking to fix the build when it comes to update and the replace thing breaks
