From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.9.5
Date: Mon, 13 Apr 2026 20:45:00 +0000
Message-ID: <501874.rc3075713208@nixpkgs.nixlore.dev>
In-Reply-To: <501874.rc3073225310@nixpkgs.nixlore.dev>
References: <501874@nixpkgs.nixlore.dev> <501874.rc3073225310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501874#discussion_r3075713208
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +      fi
> +    done
> +
> +    ln -s "$ZAPRET_BASE/blockcheck2.sh" "$out/bin/blockcheck2"
> +
> +    ${lib.optionalString stdenv.hostPlatform.isLinux ''
> +      install -Dm644 "init.d/systemd/nfqws2@.service" -t "$out/lib/systemd/system"
> +    ''}

Hm, but running it through nixfmt puts it over 5 lines like this? Which takes more space and in my opinion looks more ugly than string interpolation. What is the advantage here of concatenation over interpolation?

```nix
  ''
  ...
  ''
  + lib.optionalString stdenv.hostPlatform.isLinux ''
    install -Dm644 "init.d/systemd/nfqws2@.service" -t "$out/lib/systemd/system"
  ''
  + ''
  ...
  '';
```
