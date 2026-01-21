From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: set default log-level to warn
Date: Wed, 21 Jan 2026 02:43:25 +0000
Message-ID: <482149.c3775873800@nixpkgs.nixlore.dev>
In-Reply-To: <482149@nixpkgs.nixlore.dev>
References: <482149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482149#issuecomment-3775873800
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of creating a new top level option and interpolating that into the command, I suggest we set the default under settings. We can enumerate the option there if we want eval time checks. eg this is sufficient without the change

```nix
  services.ntpd-rs = {
    settings = {
      observability.log-level = "warn";
    };
  };
```
