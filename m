From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-module-pomodoro: init at 0-unstable-2025-07-28
Date: Mon, 11 Aug 2025 11:55:20 +0000
Message-ID: <432523.rc2266480291@nixpkgs.nixlore.dev>
In-Reply-To: <432523.patch.21c82ffac233@nixpkgs.nixlore.dev>
References: <432523@nixpkgs.nixlore.dev> <432523.patch.21c82ffac233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432523#discussion_r2266480291
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cargoHash = "sha256-N1xuKml9cRDix0SOVBKJydTN35EKk+ohnXhInsMG3HY=";
> +
> +  checkFlags = [
> +    # Permission denied on /homeless-shelter/.cache/ directory
> +    "--skip test_cache_dir_creation"
> +    "--skip test_store_and_restore"
> +    "--skip test_store_and_restore_mismatched_config"
> +  ];

If that's the reason, better set a writable HOME
```suggestion
  nativeCheckInputs = [
    writableTmpDirAsHomeHook
  ];
```
(yes, it's that bulky, but serves its purpose)
