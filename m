From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Wed, 29 Oct 2025 06:50:53 +0000
Message-ID: <456583.rc2471911394@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2471911394
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      Description=wl_shimeji's overlay daemon
> +
> +      [Service]
> +      Type=simple
> +      ExecStart=$out/bin/shimeji-overlayd
> +      EOF
> +      wrapProgram $out/bin/shimejictl \
> +        --set PYTHONPATH "${python}/lib/python3.11/site-packages" \

python313 can't have `lib/python3.11` dir, make sure to nixify that part
```suggestion
        --set PYTHONPATH "${python.sitePackages}" \
```
