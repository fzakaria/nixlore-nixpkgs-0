From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_37: remove, electron_37-bin: mark as insecure
Date: Sat, 31 Jan 2026 22:02:27 +0000
Message-ID: <485007.rc2750095102@nixpkgs.nixlore.dev>
In-Reply-To: <485007.rc2741079827@nixpkgs.nixlore.dev>
References: <485007@nixpkgs.nixlore.dev> <485007.rc2741079827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485007#discussion_r2750095102
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix

Yeah, they can be removed because (in the order they appear in the patch):
- `versionRange "141" "142"` only applies to M141 not M140 nor M142
- `chromiumVersionAtLeast "142" && lib.versionOlder rustcVersion "1.90"` is always `false` because `rustc.version` is `1.92.0` on `unstable` and `1.91.1` on `release-25.11`
- `chromiumVersionAtLeast "142" && lib.versionOlder rustcVersion "1.91"` is always `false` because `1.91` < `1.91.1`
- `!chromiumVersionAtLeast "142"` is gated behind the `!isElectron` a few lines above
- `!isElectron && chromiumVersionAtLeast "142"` is gated behind `!isElectron`

Hope that makes sense
