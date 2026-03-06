From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 06 Mar 2026 23:17:16 +0000
Message-ID: <495303.c4014722976@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4014722976
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if that works it should address the LoadCredential question, yeah.

Wasn't this answered with the snippet I shared above with `LaodCredential` and `DynamicUser`?

> on another note, i no longer see the round-trip mechanism in this version. that makes me wonder if my earlier classification of whether cases needed such a round-trip is still relevant.

Note that a full cycle never existed because then you get into infinite recursion. What we have is a dual link between the consumer and the provider done by the end user. This is the case here too. Let's take as example stash for the consumer and sops-nix for the provider. The code for linking both looks like this:
```nix
{ config, ... }:
{
  config = {
    sops.secrets."stash/password".input = config.stash.passwordFile.input;  # 1
    stash.passwordFile.output = config.sops.secrets."stash/password".output;  # 2
  };
}
```
Using the same numbers as above, the following diagram presents the situation:

https://github.com/user-attachments/assets/e42ece25-b280-4d79-a65f-02623a51b385

1. The end user links the input of the consumer to the input of the provider. This defines the owner, group and mode in sops-nix from the default values in stash.
2. The end user links the output of the provider to the output of the consumer. This defines the path in stash from the default values in sops-nix.
3. The provider uses the values from its input to set some options.
4. The output path is in this particular case set uniquely from the attr name the end user chose but it could be derived from the input in other contracts.

What the other PRs had on top of this was a way to generate the consumer and provider options from a unique definition, ensuring their compatibility. There never was a full cycle there either.
