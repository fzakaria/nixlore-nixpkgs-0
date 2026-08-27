From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: init at 6.52.0
Date: Thu, 27 Aug 2026 14:26:19 +0000
Message-ID: <557065.rc3872672876@nixpkgs.nixlore.dev>
In-Reply-To: <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
References: <557065@nixpkgs.nixlore.dev> <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557065#discussion_r3872672876
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stashcat/update.py b/pkgs/by-name/st/stashcat/update.py
> @@ -0,0 +1,99 @@
> [...]
> +from debian.deb822 import Packages, Release
> +from debian.debian_support import Version
> +
> +# The repo is http-only, so Packages (which carries the actual download
> +# hashes) is verified against the gpg-signed Release file before use.
> +DIST_URL = "http://deb.stashcat.com/repo01/dists/stashcat-dc"
> +PACKAGES_PATH = "main/binary-amd64/Packages"
> +KEY_URL = "http://deb.stashcat.com/stashcat.repo.key"

Please add the key either as a file and then load it from that file or add the key as a multi line string to this python script.
