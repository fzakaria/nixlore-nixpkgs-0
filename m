From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 17:05:50 +0000
Message-ID: <456583.rc2478878870@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2478878870
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      Type=simple
> +      ExecStart=$out/bin/shimeji-overlayd
> +      EOF
> +      wrapProgram $out/bin/shimejictl \
> +        --set PYTHONPATH "${python.sitePackages}" \
> +        --prefix PATH : ${lib.makeBinPath [ python ]}
> +    '';
> +

```suggestion
  postPatch = ''
    substituteInPlace systemd/wl_shimeji.service \
      --replace-fail "/usr/bin" "$out"
  '';
```
1. python wrapping is no longer necessary
2. Systemd service can be patch in a muuuuuch simpler way
