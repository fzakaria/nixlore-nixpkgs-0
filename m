From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daktari: init at 0.0.319
Date: Sun, 26 Apr 2026 20:12:15 +0000
Message-ID: <503764.rc3144091959@nixpkgs.nixlore.dev>
In-Reply-To: <503764.patch.e1489edcf0e2@nixpkgs.nixlore.dev>
References: <503764@nixpkgs.nixlore.dev> <503764.patch.e1489edcf0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503764#discussion_r3144091959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonRelaxDeps = true;
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # pyclip is broken on macOS in nixpkgs; make clipboard support optional
> +    sed -i '/pyclip/d' requirements.txt
> +    substituteInPlace daktari/result_printer.py \
> +      --replace-fail "import pyclip" "try:${"\n"}    import pyclip${"\n"}except ImportError:${"\n"}    pyclip = None"

I would rather use a patch for this.
