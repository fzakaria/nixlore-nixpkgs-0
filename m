From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Wed, 24 Dec 2025 15:35:37 +0000
Message-ID: <469282.c3690111777@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3690111777
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RavingGrob it shouldn't, but you can test removing some of the hardening options by running:

```
systemctl --runtime edit jellyfin.service 
```

And adding this to the drop-in file:

```dosini
[service]
CapabilityBoundingSet=~
ProcSubset=all
ProtectClock=false
ProtectProc=default
ProtectSystem=false
SystemCallFilter=
```
