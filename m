From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] balatro: add support for Google Play and Xbox PC editions
Date: Sat, 07 Feb 2026 07:26:07 +0000
Message-ID: <487860.c3863863721@nixpkgs.nixlore.dev>
In-Reply-To: <487860@nixpkgs.nixlore.dev>
References: <487860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487860#issuecomment-3863863721
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also confirmed that the rewrite of @antipatico's patch is working:

```lua
    if love.system.getPlatform and love.system.getPlatform() == 'tvos' then 
        self.F_CONTROLLER_REQUIRED = true
        self.F_LOCAL_CLIPBOARD = true
        self.F_LINKTREE = false
    end

    if love.system.getOS() == 'Linux' then
    self.F_SAVE_TIMER = 5
    self.F_DISCORD = true
    self.F_ENGLISH_ONLY = false
end

if love.system.getOS() == 'Nintendo Switch' then
```
