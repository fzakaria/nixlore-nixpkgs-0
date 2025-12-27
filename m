From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srt-xtransmit: init at 0.2.0
Date: Sat, 27 Dec 2025 15:16:02 +0000
Message-ID: <473609.rc2649184441@nixpkgs.nixlore.dev>
In-Reply-To: <473609.patch.ca83eeea5f27@nixpkgs.nixlore.dev>
References: <473609@nixpkgs.nixlore.dev> <473609.patch.ca83eeea5f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473609#discussion_r2649184441
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srt-xtransmit/package.nix b/pkgs/by-name/sr/srt-xtransmit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ];
> +
> +  # Upstream CMake does not install srt-xtransmit by default.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 bin/srt-xtransmit $out/bin/srt-xtransmit

```suggestion
    install -Dm755 bin/srt-xtransmit -t $out/bin
```
