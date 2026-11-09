From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: link libxcrypt when not using PAM
Date: Mon, 09 Nov 2026 01:55:39 +0000
Message-ID: <584802.rc4508782481@nixpkgs.nixlore.dev>
In-Reply-To: <584802.patch.80d1536c5d19@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev> <584802.patch.80d1536c5d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802#discussion_r4508782481
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix

I'd prefer something like this instead, since it makes the branches more apparent:

```suggestion
  ++ lib.singleton (if withPam then pam else libxcrypt)
```

Since `suggest`s apparently aren't allowed on unchanged lines: Instead of `singleton` I'd move `(if withPam then pam else libxcrypt)` just further up into the list brackets.
