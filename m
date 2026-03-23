From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tink-tinkey: init at 1.14.1
Date: Mon, 23 Mar 2026 06:28:49 +0000
Message-ID: <502320.rc2973128235@nixpkgs.nixlore.dev>
In-Reply-To: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev> <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320#discussion_r2973128235
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  meta = with lib; {
> +    description = "A command line tool for Tink.";
> +    homepage = "https://github.com/tink-crypto/tink-tinkey";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ tbutter ];
> +    mainProgram = "tinkey";
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Command line tool for Tink";
    homepage = "https://github.com/tink-crypto/tink-tinkey";
    inherit (jre_minimal.meta) platforms;
    license = lib.licenses.asl20;
    mainProgram = "tinkey";
    maintainers = with lib.maintainers; [ tbutter ];
  };
```
