From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 11:01:48 +0000
Message-ID: <468537.rc2596232975@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596202577@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596202577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596232975
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    '';
> +  };
> +
> +  libPath =
> +    lib.makeLibraryPath [
> +      cups
> +      libusb1
> +      libxml2_13

Thank you for the review, I'll fix the problems you've noted. Considering this one: the driver needs libxml2.so.2, which nix-locate revealed to be in this exact version of libxml2_13. I've just tested, to be sure, the newer version and it indeed doesn't work. Added a comment and a note in the commit message.
