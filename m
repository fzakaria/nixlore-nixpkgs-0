From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 17:49:38 +0000
Message-ID: <478977.rc2702600298@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702600298
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    # Install scripts and configs
> +    install -Dm755 blockcheck2.sh -t $out/opt/zapret2/
> +    install -Dm644 blockcheck2.d/custom/* -t $out/opt/zapret2/blockcheck2.d/custom/
> +    install -Dm644 blockcheck2.d/standard/* -t $out/opt/zapret2/blockcheck2.d/standard/
> +    install -Dm644 files/fake/* -t $out/opt/zapret2/files/fake/
> +    install -Dm644 common/* -t $out/opt/zapret2/common/
> +    install -Dm644 lua/* -t $out/opt/zapret2/lua/

`opt/zapret2` is a weird prefix to use, the zapret1 package uses `usr/share/zapret` which is still weird. Personally I would put just `share/zapret2` (so then it would be available at `/run/current-system/sw/share/zapret2` if added to `environment.systemPackages`). NixOS doesn't use neither `/usr` nor `/opt`.
