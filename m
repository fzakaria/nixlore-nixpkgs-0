From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrc-wrapper-go: init at v1.3.8-2
Date: Tue, 16 Sep 2025 18:05:18 +0000
Message-ID: <443525.rc2353270218@nixpkgs.nixlore.dev>
In-Reply-To: <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
References: <443525@nixpkgs.nixlore.dev> <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443525#discussion_r2353270218
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrc-wrapper-go/package.nix b/pkgs/by-name/nr/nrc-wrapper-go/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "NoRisk-Client wrapper for 3rd-Party Minecraft launchers written in go";
> +    homepage = "https://github.com/technicfan/nrc-wrapper-go/tree/main";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;
> +    mainProgram = "nrc-wrapper";
> +    maintainers = with maintainers; [mzntori];
> +  };

```suggestion
  meta = {
    description = "NoRisk-Client wrapper for 3rd-Party Minecraft launchers written in go";
    homepage = "https://github.com/technicfan/nrc-wrapper-go";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.all;
    mainProgram = "nrc-wrapper";
    maintainers = with lib.maintainers; [ mzntori ];
  };
```
1. `with` before attrsets (especially `with lib`) was abused to death in the past and is now frowned upon. just prepend `lib.`
2. the maintainers line didn't fit Nixfmt v1's formatting. use it for Nixpkgs contributions
