From: "x45iq" <x45iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Tue, 26 May 2026 16:32:47 +0000
Message-ID: <524488.c4546249211@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4546249211
X-GitHub-Login: x45iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steam doesn't start for me anyway. But deleting
```
// lib.optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
    buildFHSEnv = pkgs.buildFHSEnv.override {
        # use the setuid wrapped bubblewrap
        bubblewrap = "${config.security.wrapperDir}/..";
    };
}
```
fixes it. But `gamescope -e -- steam` with CAP_SYS_NICE for gamescope enabled still not working
