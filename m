From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Tue, 07 Oct 2025 07:26:00 +0000
Message-ID: <449374.rc2409657435@nixpkgs.nixlore.dev>
In-Reply-To: <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev> <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#discussion_r2409657435
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playball/package.nix b/pkgs/by-name/pl/playball/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/paaatrick/playball/releases/tag/v${version}";
> +    description = "Watch MLB games from the comfort of your own terminal";
> +    mainProgram = "playball";
> +    homepage = "https://github.com/paaatrick/playball";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nickthegroot ];
> +  };

```suggestion
  meta = {
    changelog = "https://github.com/paaatrick/playball/releases/tag/v${version}";
    description = "Watch MLB games from the comfort of your own terminal";
    mainProgram = "playball";
    homepage = "https://github.com/paaatrick/playball";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nickthegroot ];
  };
```
`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon. Just prepend `lib.` where necessary, it's just 4 chars
