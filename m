From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonscraper: init at 1.5.13
Date: Sat, 29 Aug 2026 17:01:59 +0000
Message-ID: <556971.rc3887153575@nixpkgs.nixlore.dev>
In-Reply-To: <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
References: <556971@nixpkgs.nixlore.dev> <556971.patch.5716d3963056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556971#discussion_r3887153575
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonscraper/package.nix b/pkgs/by-name/mo/moonscraper/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +  # Required because unity uses a hard-coded font path for legacy text boxes (similar to unityhub?)
> +  # avformat.58 is required from ffmpeg_4 when exporting tracks
> +  fhsEnv = buildFHSEnv {
> +    name = "moonscraper-fhs-env";
> +    runScript = "";
> +    targetPkgs = pkgs: [
> +      liberation_ttf
> +      (pkgs.lib.getLib pkgs.ffmpeg_4)

```suggestion
      (pkgs.lib.getLib pkgs.ffmpeg_4) # -> avformat.58 needed when exporting tracks
```
