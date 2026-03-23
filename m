From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.taskw-ng: fix build
Date: Mon, 23 Mar 2026 08:37:02 +0000
Message-ID: <501431.c4108897444@nixpkgs.nixlore.dev>
In-Reply-To: <501431@nixpkgs.nixlore.dev>
References: <501431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501431#issuecomment-4108897444
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze Oh thanks for pointing this out!
> 
> I reverted the bump commit and set `skipBulkUpdate`. It should work with the update script:
> 
> ```python
> def _skip_bulk_update(attr_name: str) -> bool:
>     return bool(_get_attr_value(f"{attr_name}.skipBulkUpdate"))
> ```

Right, the existing `passthru.updateScript` is not a problem as it uses nix-update, which goes by latest release (in terms of time, not version) by default. Thanks!
