From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail-disable-sandbox-check: init at 0.9.74
Date: Tue, 03 Feb 2026 19:59:02 +0000
Message-ID: <430512.c3843362172@nixpkgs.nixlore.dev>
In-Reply-To: <430512@nixpkgs.nixlore.dev>
References: <430512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430512#issuecomment-3843362172
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be achieved with:

```nix
firejail.overrideAttrs (oldAttrs: {
  configureFlags = oldAttrs.configureFlags ++ [ "--disable-sandbox-check" ];
})
```

Creating a separate package for it is unnecessary.
