From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 07:21:17 +0000
Message-ID: <497465.rc3008004325@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3008004325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +      --zsh <($out/bin/${finalAttrs.meta.mainProgram} --completions zsh) \
> +      --fish <($out/bin/${finalAttrs.meta.mainProgram} --completions fish)
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "t3code";
> +      desktopName = "T3 Code (Alpha)";

```suggestion
      desktopName = "T3 Code";
```

Probably should remove "(Alpha)", I'm afraid when it's no longer alpha, we are going to forget to remove this.
