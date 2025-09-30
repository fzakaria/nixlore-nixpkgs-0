From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 09:30:07 +0000
Message-ID: <447265.rc2390555383@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2390406185@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2390406185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390555383
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,103 @@
> [...]
>        markus1189
> +      mirkolenz
>        omarjatoi
>        xiaoxiangmoe
>      ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      mainProgram = "claude";
> +    platforms = lib.attrNames platforms;

we have gemini-cli and gemini-cli-bin

- building from source should always be preferred where possible, prebuild packages may contain older/different/unpatched( to work with nixos)  versions of dependencies
- gemini-cli is also harder to maintain and update ( its also very fast moving target ), but gemini-cli-bin is easier to update
