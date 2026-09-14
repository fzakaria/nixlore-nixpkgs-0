From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto25: jspawnhelper missing executable bit
Date: Mon, 14 Sep 2026 06:54:52 +0000
Message-ID: <510605.c5660178536@nixpkgs.nixlore.dev>
In-Reply-To: <510605@nixpkgs.nixlore.dev>
References: <510605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510605#issuecomment-5660178536
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 17 & 21, the file is executable:

```
ll /nix/store/xw3401dwbdgzkl2zframfdnv8056zraw-corretto17-17.0.17.10.1/lib/corretto/lib/jspawnhelper
-r-xr-xr-x 1 root root 29K janv.  1  1970 /nix/store/xw3401dwbdgzkl2zframfdnv8056zraw-corretto17-17.0.17.10.1/lib/corretto/lib/jspawnhelper

ll /nix/store/hwjwbv44p3skahm4kahwsidgai0im3jp-corretto21-21.0.9.11.1/lib/corretto/lib/jspawnhelper
-r-xr-xr-x 1 root root 29K janv.  1  1970 /nix/store/hwjwbv44p3skahm4kahwsidgai0im3jp-corretto21-21.0.9.11.1/lib/corretto/lib/jspawnhelper
```

And running the command that reproduces the error with Corretto21 (i.e. `nix-shell -I nixpkgs=channel:nixos-unstable -p corretto21 gradle_9 --run 'gradle --stacktrace --debug'`) works fine.
