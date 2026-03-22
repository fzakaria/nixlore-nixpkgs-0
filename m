From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readeck: 0.21.5 -> 0.22.2
Date: Sun, 22 Mar 2026 08:49:50 +0000
Message-ID: <496524.c4105830982@nixpkgs.nixlore.dev>
In-Reply-To: <496524@nixpkgs.nixlore.dev>
References: <496524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496524#issuecomment-4105830982
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ERROR: npmDepsHash is out of date
> 
> The package-lock.json in src is not the same as the in /nix/store/ryq3pc7ciwq2jm9izl4kn23s391zw5h4-npm-deps.
> ```

Hmm very strange. I added `passthru.updateScript` and then ran `nix-shell maintainers/scripts/update.nix --argstr package readeck`, and I got the exact same hashes as this PR, so apparently this should have been working perfectly. I have no idea why ryantm bot is failing. Is it using a different default update script than simply calling `nix-update`?
