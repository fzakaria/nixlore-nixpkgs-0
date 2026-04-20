From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 22:47:06 +0000
Message-ID: <494870.rc3114076850@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114076850
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
> @@ -0,0 +1,76 @@
> [...]
> +    {
> +      name,
> +      option,
> +      value,
> +      fileOption,
> +    }:
> +    lib.optional (value != null)
> +      "services.kopia.backups.${name}: ${option} is set as plain text and will be world-readable in the Nix store. Consider using ${fileOption} instead.";

Are you sure it's worth it to have both options in the first place?
If a user decides they don't care about security, they can simply use `pkgs.writeText`

```
foobarFile = pkgs.writeText "foobar" "my-super-safe-secret";
```

I think it'd be best to focus on the 'intended' usage

(comment applies to all usage sites)
