From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: 1.11.2 -> 1.11.3, tinyproxy: add patch for CVE-2026-31842
Date: Mon, 13 Apr 2026 12:16:20 +0000
Message-ID: <509511.rc3072902595@nixpkgs.nixlore.dev>
In-Reply-To: <509511.patch.a0ecf8fa7e9d@nixpkgs.nixlore.dev>
References: <509511@nixpkgs.nixlore.dev> <509511.patch.a0ecf8fa7e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509511#discussion_r3072902595
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyproxy/package.nix b/pkgs/by-name/ti/tinyproxy/package.nix
> @@ -10,15 +11,24 @@
> [...]
>      owner = "tinyproxy";
>    };
>  
> +  patches = [
> +    # Fix case-sensitive matching of "chunked" (CVE-2026-31842)
> +    (fetchpatch2 {
> +      name = "fix-chunked-case-sensitivity.patch";
> +      url = "https://github.com/tinyproxy/tinyproxy/commit/8af33fabdd6638672d1f5c300a677fd2731fbcde.patch";

```suggestion
      name = "CVE-2026-31842-fix-chunked-case-sensitivity.patch";
      url = "https://github.com/tinyproxy/tinyproxy/commit/879bf844abffa0bf5fae6aff0c73179024dd9f98.patch";
```

`8af33fabdd6638672d1f5c300a677fd2731fbcde` comes from a fork, it might be garbage collected at some point.
