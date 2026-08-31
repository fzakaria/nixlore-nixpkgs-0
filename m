From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Mon, 31 Aug 2026 18:39:12 +0000
Message-ID: <558477.rc3897298018@nixpkgs.nixlore.dev>
In-Reply-To: <558477.rc3896971834@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev> <558477.rc3896971834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#discussion_r3897298018
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -1012,7 +1012,10 @@ in
>            User = "hass";
>            Group = "hass";
>            WorkingDirectory = cfg.configDir;
> -          Restart = "on-failure";
> +          Restart = "always";

done. I read that the default for restarting was 100ms and found that too short especially as home-assistant is big and is likely to run on constrained hosts (I have mine on an APU4). I couldn't find any upstream recommendation.

```
$ systemctl show home-assistant
...
Restart=always
RestartMode=normal
NotifyAccess=none
RestartUSec=100ms
RestartSteps=0
RestartMaxDelayUSec=infinity
RestartUSecNext=100ms
```
