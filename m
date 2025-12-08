From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] less: 679 -> 685
Date: Mon, 08 Dec 2025 16:02:36 +0000
Message-ID: <452499.c3627723876@nixpkgs.nixlore.dev>
In-Reply-To: <452499@nixpkgs.nixlore.dev>
References: <452499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452499#issuecomment-3627723876
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting here since this doesn't make sense until this is merged.

We could add a `passthru.updateScript` if we started using https://github.com/gwsw/less to get the source, since releases are tagged with suffix `-rel`, see [v685-rel](https://github.com/gwsw/less/releases/tag/v685-rel).

```nix
passthru.updateScript = gitUpdater { rev-suffix  = "-rel"; };
```

EDIT: `./configure` needs to be created if the tag is used (`make -f Makefile.aut distfiles`)
