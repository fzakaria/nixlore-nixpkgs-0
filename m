From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Tue, 23 Jun 2026 19:14:04 +0000
Message-ID: <531832.rc3462296200@nixpkgs.nixlore.dev>
In-Reply-To: <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3462296200
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  meta = {
> +    description = "Keyboard-first local Markdown notes with Vim motions, diagrams, and MCP integration";
> +    homepage = "https://zennotes.org/";
> +    changelog = "https://github.com/ZenNotes/zennotes/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ justkrysteq ];
> +    mainProgram = finalAttrs.pname;
> +    inherit (electron.meta) platforms;

Please write the platforms this package supports in its upstream repo. This doesn't really do anything useful, and if Electron doesn't support a platform the build will fail regardless. 
```suggestion
    platforms = [ ... ];
```
