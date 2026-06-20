From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sat, 20 Jun 2026 08:53:16 +0000
Message-ID: <533115.rc3445715444@nixpkgs.nixlore.dev>
In-Reply-To: <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3445715444
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  LIBJACK2 = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  postPatch = ''
> +    substituteInPlace src/jack.py \
> +      --replace-fail "_find_library('libjack64')" "''${LIBJACK2@Q}" \
> +      --replace-fail "_find_library('libjack')" "''${LIBJACK2@Q}" \
> +      --replace-fail "_find_library('jack')" "''${LIBJACK2@Q}"

```suggestion
      --replace-fail "_find_library('libjack64')" "'$LIBJACK2'" \
      --replace-fail "_find_library('libjack')" "'$LIBJACK2'" \
      --replace-fail "_find_library('jack')" "'$LIBJACK2'"
```

Maybe a bit simpler. I don't think we need bash escaping here.
