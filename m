From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Mon, 23 Mar 2026 00:56:11 +0000
Message-ID: <492341.rc2972388098@nixpkgs.nixlore.dev>
In-Reply-To: <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev> <492341.patch.fbe6eb952a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#discussion_r2972388098
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -68,6 +78,31 @@ in
> [...]
> +        ++ lib.optional (lib.elem "sendspin" cfg.providers) 8927;
> +      # The information published by Apple 1 seem to not apply to libraop.
> +      # The closest we could find that represents the port range being used as observed by tcpdump is the ephemeral port range.
> +      # 1: https://support.apple.com/en-us/103229#:~:text=49152%E2%80%93-,65535,-TCP%2C%20UDP
> +      # 2: https://en.wikipedia.org/wiki/Ephemeral_port#Range
> +      allowedUDPPortRanges = lib.mkIf (lib.elem "airplay" cfg.providers) [
> +        {
> +          from = 32768;

```suggestion
          from = 49152;
```

per the first link.
