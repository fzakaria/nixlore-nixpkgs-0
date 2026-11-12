From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Thu, 12 Nov 2026 06:37:21 +0000
Message-ID: <586342.rc4547154123@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542380114@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542380114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4547154123
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyemf3" ];
> +
> +  meta = with lib; {
> +    description = "Pure Python Enhanced Metafile Library";
> +    homepage = "https://github.com/jeremysanders/pyemf3/";
> +    license = licenses.lgpl21Only;
> +    platforms = platforms.linux;

Initially it was simply an indication that I only tested it on Linux.

However, it turns out that `pyemf3` should be portable across operating systems, though with an architecture caveat.

Its implementation uses Python’s standard library and writes EMF files directly; it does not call Windows GDI. Upstream declares it OS-independent, and the built wheel is py3-none-any. Removing the Linux-only restriction is justified.

However, “pure Python” does not guarantee every architecture works. [Its serialization code](https://github.com/jeremysanders/pyemf3/blob/v3.3/pyemf3/field.py#L208) uses native-endian struct formats such as "i" and "ii" for some fields, despite EMF requiring little-endian data. I confirmed those formats in the installed package.

Until that is fixed upstream, a defensible declaration would to inherit Python’s platforms and add:
```nix
   badPlatforms = lib.platforms.bigEndian;
```

However, I opened a PR https://github.com/jeremysanders/pyemf3/pull/8 to upstream fixing this behaviour and adding a corrsponding test, and also added it here. So yes, now it can be removed.
