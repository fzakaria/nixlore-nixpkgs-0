From: "font44" <font44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Mon, 16 Nov 2026 22:58:17 +0000
Message-ID: <581614.rc4592852850@nixpkgs.nixlore.dev>
In-Reply-To: <581614.rc4588372248@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev> <581614.rc4588372248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#discussion_r4592852850
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
> @@ -43,12 +46,20 @@ buildDotnetModule rec {
>      "PATH"
>      ":"
>      "${lib.makeBinPath [
> +      bash

ErsatzTV runs the MPEG-TS script behind `/iptv/channel/{number}.ts` with `Cli.Wrap("bash")` ([MpegTsScriptService.cs](https://github.com/ErsatzTV/legacy/blob/v26.11.6/ErsatzTV.Infrastructure/FFmpeg/MpegTsScriptService.cs#L124)). The service PATH doesn't have bash, so that endpoint failed with `Win32Exception: An error occurred trying to start process 'bash' ... No such file or directory`.

It isn't related to the Next engine (26.11.3 calls bash the same way), so I moved it to its own commit and added a comment in the package.
