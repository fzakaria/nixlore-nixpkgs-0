From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: refactor x86_64-linux to use official sources, add update script
Date: Sun, 31 Aug 2025 23:13:37 +0000
Message-ID: <438810.rc2312667886@nixpkgs.nixlore.dev>
In-Reply-To: <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
References: <438810@nixpkgs.nixlore.dev> <438810.patch.ecec1b741169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438810#discussion_r2312667886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/update-x86_64.py b/pkgs/by-name/wi/widevine-cdm/update-x86_64.py
> @@ -0,0 +1,148 @@
> [...]
> +    install -vD _platform_specific/linux_x64/libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = import ./meta.nix lib;
> +  passthru.updateScript = ./update-x86_64.py;
> +}})""")

Update scripts should not generate nix files like that as it is very likely that with the next update we need to retrofit changes to the update script which is just a churn. If replacing the hashes and download URLs is not possible with simple regex's we can always write a simple nix or json file to import it. But just replacing ``version = ".*"`` and likewise url and hash should not be that difficult.
