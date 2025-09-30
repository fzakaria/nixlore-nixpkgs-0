From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 09:17:45 +0000
Message-ID: <447265.rc2390499107@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2390406185@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2390406185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390499107
X-GitHub-Login: mirkolenz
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

Good idea, but I'm not sure if it's worth it to maintain two separate derivations that effectively do the same thing. One reason to propose this new package was to reduce the overall complexity, function-wise they should be the same. If now we need to update two packages for each update, I think it may even be better to drop my proposal altogether and stick to the node-based build.

The only platform not supported by the native installation seems to be i686, but I'm not sure if there is a significant number of users still on a 32bit system that want to use claude-code. What do you think?
