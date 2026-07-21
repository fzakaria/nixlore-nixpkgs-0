From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 21 Jul 2026 15:33:29 +0000
Message-ID: <544077.rc3623489061@nixpkgs.nixlore.dev>
In-Reply-To: <544077.patch.a8add3580ccd@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev> <544077.patch.a8add3580ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#discussion_r3623489061
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  meta = {
> +    description = "Fast, local, Logseq-compatible outliner";
> +    homepage = "https://github.com/martinkoutecky/tine";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "tine";
> +    maintainers = with lib.maintainers; [ fcosanabria ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.unix;
```
The use of `stdenv.platform.isLinux` implies that this program *should* build on machines that aren't Linux as well.
