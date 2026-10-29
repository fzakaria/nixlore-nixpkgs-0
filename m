From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 09:42:14 +0000
Message-ID: <524420.rc4410779082@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4410779082
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,151 @@
> [...]
> +            ExecStartPre =
> +              let
> +                install = lib.getExe' pkgs.coreutils "install";
> +                yq = lib.getExe pkgs.yq-go;
> +              in
> +              pkgs.writeShellScript "wings-pre" ''
> +                ${install} -d -m 0700 /etc/pelican
> +                ${yq} eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \

```suggestion
              pkgs.writeShellScript "wings-pre" ''
                ${lib.getExe pkgs.yq-go} eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
```

The install command has been made redundant by the addition of the tmpfiles rules, and I don't see a reason to keep the `let in` if it's just being used for `yq`
