From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pomo: init at 1.2.1
Date: Thu, 02 Apr 2026 07:22:19 +0000
Message-ID: <504796.c4175220283@nixpkgs.nixlore.dev>
In-Reply-To: <504796@nixpkgs.nixlore.dev>
References: <504796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504796#issuecomment-4175220283
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily `panic: open /etc/protocols: operation not permitted` on Darwin is easy to fix, just redirect it:

```nix
  nativeCheckInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [ libredirect.hook ];

  preCheck = lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
  '';
```
(Don't forget to add `iana-etc`, `libredirect` at the top!)
