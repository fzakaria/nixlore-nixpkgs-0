From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common-updater-scripts: refactor
Date: Mon, 28 Sep 2026 13:42:36 +0000
Message-ID: <560016.rc4122838923@nixpkgs.nixlore.dev>
In-Reply-To: <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
References: <560016@nixpkgs.nixlore.dev> <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560016#discussion_r4122838923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -24,8 +24,8 @@ failMark() {
>          local attr=$1
>          shift 1
>  
> -        echo "$attr: $@" >&2
> -        echo $attr >> failed-marks.txt
> +        printf "%s: %s" "$attr" "$@" >&2

This seems to produce a different output:

```
attr: foobar: baz
```

rather than the previous:

```
attr: foo bar baz
```


Now `failMark` is currently always called with two arguments but either we should make that official by replacing `"$@"` with `"$2"`, or we should continue to support the old multi-argument format.
