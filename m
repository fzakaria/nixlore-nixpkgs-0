From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 18:01:11 +0000
Message-ID: <494870.rc3156221896@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3156221896
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
> @@ -0,0 +1,455 @@
> [...]
> +    installPhase = ''
> +      mkdir $out
> +      echo some_file > $out/some_file
> +      echo some_other_file > $out/some_other_file
> +      mkdir $out/a_dir
> +      echo a_file > $out/a_dir/a_file
> +    '';
> +  };

```suggestion
  testDir = pkgs.runCommand "test-files-to-backup" {} ''
    mkdir -p $out/a_dir
    echo some_file > $out/some_file
    echo some_other_file > $out/some_other_file
    echo a_file > $out/a_dir/a_file
  '';
```
