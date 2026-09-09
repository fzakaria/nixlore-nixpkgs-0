From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 03:51:02 +0000
Message-ID: <557896.rc3964469125@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964469125
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-enable-testing"
> +  ];
> +
> +  nativeBuildInputs = [
> +    swift
> +    swiftpm
> +  ];
> +

The old package did this:

```
ln -s $renderArtifact/dist $out/share/docc/render
```

The new one doesn't, which results in:

```
>  ./result/bin/docc convert
warning: Invalid or missing HTML template directory
Invalid or missing HTML template directory, relative to the docc executable, at: '/Users/ihrachyshka/src/nixpkgs/swift/result/share/docc/render'.
Set the 'DOCC_HTML_DIR' environment variable to use a custom HTML template.

Conversion will continue, but the produced DocC archive will not be compatible with static hosting environments.
```
