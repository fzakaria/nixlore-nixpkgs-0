From: "MBanucu" <MBanucu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.exfat-raw: init at 0.1.2
Date: Fri, 29 May 2026 13:47:35 +0000
Message-ID: <524550.rc3324732644@nixpkgs.nixlore.dev>
In-Reply-To: <524550.rc3320156969@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev> <524550.rc3320156969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550#discussion_r3324732644
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # Integration tests require sudo (losetup + mount) and are skipped
> +  # in the Nix sandbox. Only sandbox-safe image-based tests are run.
> +  checkPhase = ''
> +    runHook preCheck
> +    python -m unittest discover -s tests -p 'test_exfat_raw_image.py' -v
> +    runHook postCheck
> +  '';

Applied, thanks!
