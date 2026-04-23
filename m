From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Thu, 23 Apr 2026 19:42:39 +0000
Message-ID: <507728.c4307369163@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4307369163
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has already trickled down to PTB, so I think we should try to get this PR over the line sooner rather than later

Once this reaches stable, nixpkgs will lag behind Discord’s current Linux packaging format, and that will prob cause breakage for Vencord, Equicord, and other 3rd party mods

I think a reasonable short-term compromise is to let the affected Discord variants (soon stable probably) become "insecure packages", that is _technically true_ now, since the shipped native modules depend on OpenSSL 1.1, and it keeps the warning visible

This would buy us more time to decide whether that is acceptable long-term. My preference is still not to keep it that way forever, even if it is _technically accurate_

---

> I wonder if [SKIP_HOST_UPDATE](https://github.com/nix-community/home-manager/blob/508daf831ab8d1b143d908239c39a7d8d39561b2/modules/programs/discord.nix#L33) will keep working after the new updater reforms...

@dtomvan It should still work in the future

`resources/app.asar` still has:

```js
const SKIP_HOST_UPDATE = 'SKIP_HOST_UPDATE';
skipHostUpdate = settings?.get(SKIP_HOST_UPDATE) || !hostUpdatable;
```

On the the "distro" variants
