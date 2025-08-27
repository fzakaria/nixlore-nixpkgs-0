From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qemu-qmp: init at 0.0.3
Date: Wed, 27 Aug 2025 14:24:23 +0000
Message-ID: <437531.rc2304098151@nixpkgs.nixlore.dev>
In-Reply-To: <437531.patch.7aa0280e7e0f@nixpkgs.nixlore.dev>
References: <437531@nixpkgs.nixlore.dev> <437531.patch.7aa0280e7e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437531#discussion_r2304098151
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qemu-qmp/default.nix b/pkgs/development/python-modules/qemu-qmp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [ "qemu.qmp" ];
> +
> +  meta = {
> +    description = "An asyncio library for communicating with QEMU Monitor Protocol (“QMP”) servers";
> +    # no changelog, included in the README of the homepage
> +    homepage = "https://gitlab.com/qemu-project/python-qemu-qmp";
> +    license = lib.licenses.lgpl2Only;

Gitlab might've recognized the license incorrently, it's actually
```suggestion
    license = with lib.licenses; [
      lgpl2Plus
      gpl2Only
    ];
```
- https://gitlab.com/qemu-project/python-qemu-qmp/-/blob/e4d0d3f835d82283ee0e48438d1b154e18303491/setup.cfg#L22-23
- https://gitlab.com/qemu-project/python-qemu-qmp/-/blob/e4d0d3f835d82283ee0e48438d1b154e18303491/qemu/qmp/legacy.py#L20-21
- https://gitlab.com/qemu-project/python-qemu-qmp/-/blob/e4d0d3f835d82283ee0e48438d1b154e18303491/qemu/qmp/__init__.py#L21-22
