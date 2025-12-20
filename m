From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sat, 20 Dec 2025 07:18:51 +0000
Message-ID: <441161.c3677513814@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3677513814
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, autsch, I have to read up on this behavior. So you are saying I should have included `gitlab: ...` to trigger an eval of that module?. 

@vcunat where is the breaking CI run/log dor next time that I can check too?

The VM test derivation should be in
`nixosTeats.gitlab.gitlab`.

So must they be flat?


```nix
gitlab = import ./gitlab/default.nix {
    inherit runTest;
  };
```

this is an attrset of two derivations: `gitlab` and `runner`.
Probably that breaks?
I try to fix asap this afternoon.
