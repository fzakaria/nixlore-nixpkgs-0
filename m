From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] journald-notify-nu: init at 0.1.0
Date: Tue, 29 Jul 2025 14:57:24 +0000
Message-ID: <429102.rc2240139479@nixpkgs.nixlore.dev>
In-Reply-To: <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
References: <429102@nixpkgs.nixlore.dev> <429102.patch.6b3c1c3f5abb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429102#discussion_r2240139479
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    install -Dm644 mod.nu $out/share/journald-notify-nu/mod.nu
> +
> +    # Create Nu script wrappers by copying and substituting path
> +    mkdir -p $out/bin
> +
> +    cp ${writers.writeNuBin "journald-notify-nu" ''use PLACEHOLDER/share/journald-notify-nu/mod.nu; mod main''}/bin/journald-notify-nu $out/bin/journald-notify-nu
> +    sed -i "s|PLACEHOLDER|$out|g" $out/bin/journald-notify-nu
> +    chmod +x $out/bin/journald-notify-nu

For each script

```suggestion
    install -Dm555 \
      ${writers.writeNu "journald-notify-nu" ''use ${placeholder "out"}/share/journald-notify-nu/mod.nu; mod main''} \
      -T $out/bin/journald-notify-nu
```

You can also factor them out into something like (unformatted):
```nix
# given each each entry, create a script called `script` that loads module `mod`
lib.concatMapStringsSep "\n" ({ script, mod }: ''
  install -Dm555 \
    ${writers.writeNu "journald-notify-${script}" ''use ${placeholder "out"}/share/journald-notify-nu/mod.nu; mod ${mod}''} \
    -T $out/bin/journald-notify-${script}
'') [
  { script = "nu"; mod = "main"; }
  { script = "monitor"; mod = "start-monitoring"; }
  { script = "test"; mod = "test-notification"; }
]
```
