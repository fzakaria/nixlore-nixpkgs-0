From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-textarea: 0.15.0 -> 0.16.0, harlequin: 2.1.2 -> 2.2.1
Date: Mon, 20 Oct 2025 22:05:33 +0000
Message-ID: <454002.rc2446241262@nixpkgs.nixlore.dev>
In-Reply-To: <454002.rc2446210813@nixpkgs.nixlore.dev>
References: <454002@nixpkgs.nixlore.dev> <454002.rc2446210813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454002#discussion_r2446241262
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
> @@ -4,63 +4,53 @@
> [...]
> -  patches = [
> -    # https://github.com/tconbeer/textual-textarea/issues/296
> -    ./textual-2.0.0.diff
> -  ];
> +  build-system = [ hatchling ];
>  
>    pythonRelaxDeps = [
> -    "textual"

Unfortunately this reintroduces the runtime issue that https://github.com/NixOS/nixpkgs/pull/446069 fixed:
```
❯ result/bin/harlequin
╭─────────────────────────────────────────────────── Traceback (most recent call last) ────────────────────────────────────────────────────╮
│ /nix/store/xb1kn6206kfsr9jj5m0lp78ay8k0z23s-harlequin-2.2.1/lib/python3.13/site-packages/harlequin/components/data_catalog/__init__.py:1 │
│ 68 in on_focus                                                                                                                           │
│                                                                                                                                          │
│   165 │                                                                                                                                  │
│   166 │   def on_focus(self) -> None:                                                                                                    │
│   167 │   │   try:                                                                                                                       │
│ ❱ 168 │   │   │   active_widget = self.query_one(f"#{self.active}").children[0]                                                          │
│   169 │   │   except NoMatches:                                                                                                          │
│   170 │   │   │   self.database_tree.focus()                                                                                             │
│   171 │   │   else:                                                                                                                      │
│                                                                                                                                          │
│ ╭──────────────── locals ─────────────────╮                                                                                              │
│ │ self = DataCatalog(classes='hide-tabs') │                                                                                              │
│ ╰─────────────────────────────────────────╯                                                                                              │
╰──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
InvalidQueryFormat: Unable to parse '#' as a query; check for syntax errors

NOTE: 1 of 2 errors shown. Run with textual run --dev to see all errors.
```

Let's wait for https://github.com/tconbeer/harlequin/issues/766.
