From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icecream-sundae: init at v1.1.0
Date: Sun, 20 Jul 2025 15:29:42 +0000
Message-ID: <426953.rc2217862511@nixpkgs.nixlore.dev>
In-Reply-To: <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev> <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953#discussion_r2217862511
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cmake
> +  ];
> +  mesonFlags = [ ];
> +
> +  meta = with lib; {
> +    description = "TUI for monitoring icecream clusters";
> +    homepage = "https://github.com/JPEWdev/icecream-sundae/";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
`licences.gpl#` (where # is 2 or 3) are deprecated (Nix values, not licences themselves), you now must specify `gpl#Only` or `gpl#Plus`. In this case, it's the latter: https://github.com/JPEWdev/icecream-sundae/blob/fadb8e9f9ca13ffe36c970b2101f481edfceae29/src/scheduler.cpp#L8
