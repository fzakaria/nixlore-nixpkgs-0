From: "macalimlim" <macalimlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: alttab
Date: Sat, 17 Jan 2026 04:28:17 +0000
Message-ID: <478315.c3762637635@nixpkgs.nixlore.dev>
In-Reply-To: <478315@nixpkgs.nixlore.dev>
References: <478315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478315#issuecomment-3762637635
X-GitHub-Login: macalimlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thegu5 Yes it is. I made a temporary fix based on the suggestions on the GCC issue you 
referenced.

Put this on `configuration.nix`

```shell
environment.systemPackages = with pkgs; [
  (alttab.overrideAttrs (old: {
    NIX_CFLAGS_COMPILE = "-std=gnu17";
  }))
];
```
