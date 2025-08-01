From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 12:12:38 +0000
Message-ID: <430097.rc2247824681@nixpkgs.nixlore.dev>
In-Reply-To: <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev> <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#discussion_r2247824681
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The developer platform for easily building reliable workflows";
> +    homepage = "https://www.inngest.com/";
> +    license = licenses.sspl;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "inngest";
> +  };

```suggestion
  meta = {
    description = "The developer platform for easily building reliable workflows";
    homepage = "https://www.inngest.com";
    license = lib.licenses.sspl;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "inngest";
  };
```
`with lib` was abused in the past and is now frowned upon. Only single units (like lists) can be `with`ed
