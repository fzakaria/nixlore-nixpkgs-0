From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 30 Oct 2025 20:52:02 +0000
Message-ID: <456882.c3470149026@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3470149026
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we able to still get this to merge somehow for the other targets and leave the arch64 target at the oldest supported version?

Could just mark `"aarch64-linux"` as [broken](https://nixos.org/manual/nixpkgs/unstable/#var-meta-broken) with a comment above like:
```nix
  meta = {
  # ...
  # Unable to fetch the aarch64 Linux AppImage see https://github.com/NixOS/nixpkgs/pull/456882 
  broken = stdenv.hostPlatform.system == "aarch64-linux";
  # ...
  };
```

btw:
```bash
curl -s https://api2.cursor.sh/updates/api/download/stable/linux-arm64/cursor | jq
```
returns
```json
{
  "downloadUrl": "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/arm64/Cursor-2.0.43-aarch64.AppImage",
  "rehUrl": "https://cursor.blob.core.windows.net/remote-releases/8e4da76ad196925accaa169efcae28c45454cce0/vscode-reh-linux-arm64.tar.gz",
  "debUrl": "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/arm64/deb/arm64/deb/cursor_2.0.43_arm64.deb",
  "rpmUrl": "https://downloads.cursor.com/production/8e4da76ad196925accaa169efcae28c45454cce3/linux/arm64/rpm/aarch64/cursor-2.0.43.el8.aarch64.rpm",
  "version": "2.0.43",
  "commitSha": "8e4da76ad196925accaa169efcae28c45454cce3"
}
```
(2.0.43 is released, still can't get the Linux ARM64 AppImage, 😅)

@aspauldingcode @Prince213 https://github.com/delafthi/nixpkgs-update-gha might be of interest, it's "designed for maintainers of fast-moving packages that receive updates more frequently than the standard nixpkgs automation can handle".
