From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 12 Sep 2024 23:10:54 +0000
Message-ID: <341215.c2347391389@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2347391389
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more information for the module:

Qubes' [boot parameters](https://github.com/QubesOS/qubes-vmm-xen/blob/0f8d32f8e919c07d608947301100229a3cf7a2af/xen.spec.in#L719-L726):
```nix
virtualisation.xen.bootParams = [ "smt=off" "gnttab_max_frames=2048" "gnttab_max_maptrack_frames=4096" ];
```

Use the C-based XenStore (as Qubes doesn't use `oxenstored` due to the lack of security support for untrusted driver domains):

```nix
virtualisation.xen.store.path = "${pkgs.qubes-vmm-xen}/bin/xenstored";
```

Also, any systemd services brought in by the module need to have their `Install` sections duplicated in Nix code. (notably, `wantedBy`.)
