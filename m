From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.harlequin-postgres: 1.2.0 -> 1.2.2
Date: Tue, 23 Sep 2025 04:44:35 +0000
Message-ID: <445353.c3322396257@nixpkgs.nixlore.dev>
In-Reply-To: <445353@nixpkgs.nixlore.dev>
References: <445353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445353#issuecomment-3322396257
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not currently related to that PR (since I can reproduce on nixos-unstable too). I'm getting this when starting harlequin:

Unable to parse '#' as a query; check for syntax errors

```
╭───────────────────── Traceback (most recent call last) ──────────────────────╮
│ /nix/store/6z7m83ayf42y29mwhxm5j5ai1wsp2k7b-harlequin-2.1.2/lib/python3.13/s │
│ ite-packages/harlequin/components/data_catalog/__init__.py:168 in on_focus   │
│                                                                              │
│   165 │                                                                      │
│   166 │   def on_focus(self) -> None:                                        │
│   167 │   │   try:                                                           │
│ ❱ 168 │   │   │   active_widget = self.query_one(f"#{self.active}").children │
│   169 │   │   except NoMatches:                                              │
│   170 │   │   │   self.database_tree.focus()                                 │
│   171 │   │   else:                                                          │
│                                                                              │
│ ╭──────────────── locals ─────────────────╮                                  │
│ │ self = DataCatalog(classes='hide-tabs') │                                  │
│ ╰─────────────────────────────────────────╯                                  │
╰──────────────────────────────────────────────────────────────────────────────╯
InvalidQueryFormat: Unable to parse '#' as a query; check for syntax errors
``` 

May need to update harlequin itself.

EDIT: Tried updating, same issue. Opened a ticket at : https://github.com/tconbeer/harlequin/issues/841

EDIT2: Fix for this issue at https://github.com/NixOS/nixpkgs/pull/446069
