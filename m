From: "dbdr" <dbdr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy3: withPackages fails for numpy
Date: Mon, 18 Aug 2025 17:25:18 +0000
Message-ID: <434497.c3197801925@nixpkgs.nixlore.dev>
In-Reply-To: <434497@nixpkgs.nixlore.dev>
References: <434497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434497#issuecomment-3197801925
X-GitHub-Login: dbdr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a PR to backport the fix to 25.05, though it seems blocked due to some failure: https://github.com/NixOS/nixpkgs/pull/408059

I'll close this issue as it amounts to a duplicate.

If anyone has the same issue, I was able to work around it by applying the patch to a local copy of meson/package.nix and use an overlay:
```
overlays = [
		(self: super: {
		 meson = pkgs.callPackage nixpkgs/pkgs/by-name/me/meson/package.nix {};
		})
	];
```
