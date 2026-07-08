From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qui: configure via environment variables
Date: Wed, 08 Jul 2026 07:35:03 +0000
Message-ID: <533995.c4912455133@nixpkgs.nixlore.dev>
In-Reply-To: <533995@nixpkgs.nixlore.dev>
References: <533995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533995#issuecomment-4912455133
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the thoughtful reviews. I reworked again as discussed. Summary of this round:

- `LoadCredential` now applies uniformly to any setting ending in `File` (`sessionSecretFile`, `databaseDsnFile`, `databasePasswordFile`, and `oidcClientSecretFile`)
- Declared the four secret options explicitly to improve documentation/visibility
- Modified the assertion to reject the plaintext version of any secret, with a message pointing towards the `File` variant
- Expanded the `settings` description (camelCase -> `QUI__*` mapping, why env vars aren't set directly, and the `LoadCredential` behavior)

Ready for another look when you get a chance!
