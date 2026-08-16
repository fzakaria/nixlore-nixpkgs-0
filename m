From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Sun, 16 Aug 2026 06:10:44 +0000
Message-ID: <530138.rc3791102841@nixpkgs.nixlore.dev>
In-Reply-To: <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.patch.731003ec4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3791102841
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

maybe instead of hardcoding use this
```nix
env.CLI_VERSION = "${builtins.head (lib.splitString "-" finalAttrs.version)}+${builtins.substring 0 7 finalAttrs.src.rev}";
env.JS_VERSION = "0.19.2+${builtins.substring 0 7 finalAttrs.src.rev}";
```

have not tested these btw!
