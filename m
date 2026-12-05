From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 14:31:30 +0000
Message-ID: <597847.c7439640991@nixpkgs.nixlore.dev>
In-Reply-To: <597847@nixpkgs.nixlore.dev>
References: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847#issuecomment-7439640991
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to

- The fact that `A@t₁ + B@t₁ + ... + Z@t₁` works perfectly does not guarantee that `A@t₂ + B@t₂ + ... + Z@t₂` will.

- If `CA@t₁ + A@t₁ + B@t₁ + ... + Z@t₁` is perfect, then I think `CA@t₂ + A@t₁ + B@t₁ + ... + Z@t₁` would also be fine.

Another idea would be

Let security experts create `NixOS/security-ca-rollover`

Then

```
nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
security-ca-rollover.url = "github:NixOS/security-ca-rollover/rolling";

nixpkgs.lib.nixosSystem {
  ca = null | security-ca-rollover;
}
```

Combine with

- nixpkgs lock may or maybe not update 

- automate daily, even hourly update security-ca-rollover lock for MAYBE NEW ERA

- repo `NixOS/security-ca-rollover` should be light weight for daily, even hourly update
