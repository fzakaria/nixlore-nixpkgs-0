From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Thu, 03 Dec 2026 23:22:16 +0000
Message-ID: <594593.rc4792987188@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.636a35bdeeec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4792987188
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = {
> +    description = "Open source Minecraft launcher designed by SJTU Minecraft Club";
> +    homepage = "https://mc.sjtu.cn/sjmcl";
> +    changelog = "https://github.com/UNIkeEN/SJMCL/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ frdrckii ];
> +    mainProgram = "SJMCL";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

On Darwin, `cargo-tauri.hook` installs a `.app` bundle into `$out/Applications/` and does not create `$out/bin/SJMCL`, so `wrapProgram $out/bin/SJMCL` in `sjmcl` fails on macOS.

```
Cannot wrap '/nix/store/vkg8jxm8n5imk0dpyk3hl6cazl7prlni-sjmcl-1.4.1/bin/SJMCL' because it does not exist
```
