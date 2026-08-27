From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: symlink upki config file in etc
Date: Thu, 27 Aug 2026 16:20:10 +0000
Message-ID: <554750.rc3873643938@nixpkgs.nixlore.dev>
In-Reply-To: <554750.patch.9ac66ddaca11@nixpkgs.nixlore.dev>
References: <554750@nixpkgs.nixlore.dev> <554750.patch.9ac66ddaca11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554750#discussion_r3873643938
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -56,9 +58,10 @@ in

This should probably start anew whenever the file is updated? Not entirely sure since it's a timed oneshot, but I think it's currently doing that restart with `${configFile}` in `ExecStart`.

```suggestion

      restartTriggers = [ config.environment.etc."upki/config.toml".source ];

```
