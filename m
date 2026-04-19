From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbb-tui: init at 1.13.4
Date: Sun, 19 Apr 2026 22:49:30 +0000
Message-ID: <511553.rc3107632586@nixpkgs.nixlore.dev>
In-Reply-To: <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
References: <511553@nixpkgs.nixlore.dev> <511553.patch.b2e3d337fa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511553#discussion_r3107632586
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbb-tui/package.nix b/pkgs/by-name/sb/sbb-tui/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "TUI client for Switzerland's public transport timetables, inspired by SBB/CFF/FFS app";
> +    homepage = "https://github.com/Necrom4/sbb-tui";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ tomasrivera ];
> +    mainProgram = "sbb-tui";
> +  };

nit: use `lib.` for each attr instead of using `with lib` at the top-level `meta` block:

```suggestion
  meta = {
    description = "TUI client for Switzerland's public transport timetables, inspired by SBB/CFF/FFS app";
    homepage = "https://github.com/Necrom4/sbb-tui";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ tomasrivera ];
    mainProgram = "sbb-tui";
  };
```
