From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 13:47:47 +0000
Message-ID: <524127.rc3436277697@nixpkgs.nixlore.dev>
In-Reply-To: <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev> <524127.patch.b9a84647c1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#discussion_r3436277697
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -41,7 +41,77 @@ let
> [...]
> +  mkArg = k: v: { inherit k v; };
> +  mkArgs =
> +    args:
> +    lib.pipe args [
> +      (lib.lists.filter ({ k, v }: k != null && v != null))
> +      (map ({ k, v }: "-${k} \"${v}\""))
> +      (lib.concatStringsSep " ")
> +    ];

This is hard to read, and looks like it's just a way to transform two arguments to a CLI flag with a value. I'd rather inline this so that the commands below are easy to read, unless there's some reason beyond a little bit of de-duplication between commands. For example, if I understand correctly, then

      (lpAdmin [
        (mkArg "p" "_tmp")
        (mkArg "v" "file:/dev/null")
      ])

below simply translates to the command string `lpadmin -p _tmp -v file:/dev/null`. If that's the case, then I'd much rather have the latter.
