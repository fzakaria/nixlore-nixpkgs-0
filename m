From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.7.1 -> 1.8.4
Date: Mon, 12 Oct 2026 23:15:12 +0000
Message-ID: <570586.rc4253156852@nixpkgs.nixlore.dev>
In-Reply-To: <570586.patch.00ce93b8aeed@nixpkgs.nixlore.dev>
References: <570586@nixpkgs.nixlore.dev> <570586.patch.00ce93b8aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570586#discussion_r4253156852
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
> @@ -15,20 +15,23 @@
> [...]
>    postPatch = ''
>      patchShebangs .
>      substituteInPlace meson.build --replace-fail \
>        "pcsc_dep.get_variable('usbdropdir')" \
>        "'$out/pcsc/drivers'"
> +    substituteInPlace meson.build --replace-fail \
> +      "pcsc_dep.get_variable('serialconfdir')" \
> +      "'$out/etc/reader.conf.d'"

```suggestion
   substituteInPlace meson.build \
     --replace-fail "pcsc_dep.get_variable('usbdropdir')" "'$out/pcsc/drivers'" \
     --replace-fail "pcsc_dep.get_variable('serialconfdir')" "'$out/etc/reader.conf.d'"
```
Just a minor style nit, would you mind changing this?
Otherwise the PR is good to go.
