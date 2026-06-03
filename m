From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: link network_aliases.json to /etc/opensnitchd
Date: Wed, 03 Jun 2026 15:42:56 +0000
Message-ID: <525887.rc3349901368@nixpkgs.nixlore.dev>
In-Reply-To: <525887.patch.1859b4a89bc7@nixpkgs.nixlore.dev>
References: <525887@nixpkgs.nixlore.dev> <525887.patch.1859b4a89bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525887#discussion_r3349901368
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -207,6 +207,7 @@ in
>        };
>        tmpfiles.rules = [
>          "d ${cfg.settings.Rules.Path} 0750 root root - -"
> +        "L+ /etc/opensnitchd/network_aliases.json - - - - ${cfg.package}/etc/opensnitchd/network_aliases.json"
>          "L+ /etc/opensnitchd/system-fw.json - - - - ${cfg.package}/etc/opensnitchd/system-fw.json"
>        ];

I see you just copied what is already there, but this is painful for overriding if necessary.
Better:

```suggestion
tmpfiles.rules = [
"d ${cfg.settings.Rules.Path} 0750 root root - -"
];
environment.etc."opensnitchd/network_aliases.json".source = "${cfg.package}/etc/opensnitchd/network_aliases.json";
environment.etc."opensnitchd/system-fw.json".source = "${cfg.package}/etc/opensnitchd/system-fw.json";
```

Maybe the creation of rules path can even be moved into service config `StateDirectory`. Creating the state directory outside the systemd service is kind of an anti-pattern.

I understand you have been copying what was already there, and i will not make a first contribution clean up the mess of other people, so i will not block on this. But I'll probably open a follow-up PR to clean this up.
