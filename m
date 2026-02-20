From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Fri, 20 Feb 2026 18:02:00 +0000
Message-ID: <492469.c3936337544@nixpkgs.nixlore.dev>
In-Reply-To: <492469@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#issuecomment-3936337544
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For systemd I'd add

```nix
CapabilityBoundingSet = "";
PrivateUsers = true;
ProcSubset = "pid";
```

which gets me down to a score of 1.3 using `systemd-analyze security`.
