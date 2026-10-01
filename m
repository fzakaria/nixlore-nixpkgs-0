From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: unable to connect on aarch64-darwin
Date: Thu, 01 Oct 2026 07:15:20 +0000
Message-ID: <560096.c5926588463@nixpkgs.nixlore.dev>
In-Reply-To: <560096@nixpkgs.nixlore.dev>
References: <560096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560096#issuecomment-5926588463
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acrobertson The package only installs the app, it still needs a `CloudflareWARP` daemon running as root to connect to

I opened https://github.com/nix-darwin/nix-darwin/pull/1684 for this back in January, but it hasn't gotten merged yet. If you want to use it in the mean time, make sure you uninstall the app from Cloudflare so its daemon doesn't stick around:

```bash
sudo "/Applications/Cloudflare WARP.app/Contents/Resources/uninstall.sh"
```

You may also run into this issue:

>  However, if you have a previous Cloudflare WARP installation and get "Failed to save to disk" when running `warp-cli registration new`, you may need to clear stale keychain entries:
> ```bash
> sudo security delete-generic-password -s "WARP" /Library/Keychains/System.keychain
> sudo launchctl unload /Library/LaunchDaemons/com.cloudflare.1dot1dot1dot1.macos.warp.daemon.plist
> sudo launchctl load /Library/LaunchDaemons/com.cloudflare.1dot1dot1dot1.macos.warp.daemon.plist
> warp-cli registration new
> ```
