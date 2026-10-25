From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: catch QMP disconnect while waiting
Date: Sun, 25 Oct 2026 18:03:45 +0000
Message-ID: <556301.rc4371816222@nixpkgs.nixlore.dev>
In-Reply-To: <556301.patch.a0a53d36ef2a@nixpkgs.nixlore.dev>
References: <556301@nixpkgs.nixlore.dev> <556301.patch.a0a53d36ef2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301#discussion_r4371816222
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/qmp.py b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
> @@ -2,7 +2,9 @@
>  import json
>  import logging
>  import os
> +import select

Please use `selectors` here, as done in https://github.com/NixOS/nixpkgs/pull/578536 for the rest.
