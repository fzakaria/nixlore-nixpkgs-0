From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 06:20:42 +0000
Message-ID: <452315.rc2462605517@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462605517
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/fonts.toml b/pkgs/by-name/mo/monaspace/fonts.toml
> @@ -0,0 +1,26 @@
> [...]
> +name = "variable"
> +destination = "truetype"
> +
> +[[fonts]]
> +hash = "sha256-okhtInxOcIjS3A2w2q6f4EloMF7I8nBuD5aSreQr9bI="
> +pname = "monaspace-nerdfonts"
> +name = "nerdfonts"
> +destination = "opentype"

I think that we can be a little more succinct by adding a `fontFamily` key in the TOML and then build the `pname` in the `nix` expression instead.
```suggestion
[[fonts]]
hash = "sha256-H6J4InGyXabZuslywuzNYqw14zymzF90JKxa7CikOIM="
variant = "static"
destination = "opentype"

[[fonts]]
hash = "sha256-76YGCy9dL3cu20hxK1lUb/WaLac5bc/yCqIT7e1Z1rM="
variant = "frozen"
destination = "truetype"

[[fonts]]
hash = "sha256-VjRZ/IWScYuAilPgVecmT6ZpLVGOKDT61H5EvolbG+w="
variant = "variable"
destination = "truetype"

[[fonts]]
hash = "sha256-okhtInxOcIjS3A2w2q6f4EloMF7I8nBuD5aSreQr9bI="
variant = "nerdfonts"
destination = "opentype"
```
