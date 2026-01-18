From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 17:45:29 +0000
Message-ID: <478977.rc2702597654@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702597654
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/ip2net --prefix PATH : ${lib.makeBinPath [ bind ]}
> +    wrapProgram $out/bin/mdig    --prefix PATH : ${
> +      lib.makeBinPath [
> +        bind
> +        nmap
> +      ]
> +    }

(Nitpick)

```suggestion
    wrapProgram $out/bin/mdig --prefix PATH : "${
      lib.makeBinPath [
        bind
        nmap
      ]
    }"
```
