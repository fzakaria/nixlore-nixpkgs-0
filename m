From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Thu, 18 Dec 2025 21:14:09 +0000
Message-ID: <432529.c3672246892@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3672246892
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree the intent is superior to the mechanism itself.

A working mechanism that I'm using in my project is based on functions that create option types.
- The base function from which a consumer and provider is create is [here](https://github.com/ibizaman/selfhostblocks/blob/main/modules/contracts/default.nix).
- It is used in the backup contract [here](https://github.com/ibizaman/selfhostblocks/blob/main/modules/contracts/backup.nix).

It's not super pretty because as you can see I needed to set defaults and defaultTexts everywhere to be able to be build the documentation. But at least [it works](https://shb.skarabox.com/contracts-backup.html)! And also, I tend to think the UX is more important than the messiness of the code.

It seems we're moving towards making this just work and refining later. I like that.
So should I create a PR with this other version of the contract mechanism? I don't mind putting in some work if it's worth it.
Otherwise, what should be the next step?

---

I like indeed `contractTypes.<type>.contracts.<name>` better than the first suggestion. Although I'm not sure I understand why giving a name to an instance is necessary. I'll need to thing about it.

---

Concerning the dual linking, I've come to terms with it. At least, the other experience I have with it is using sops-nix with for example, this alone won't work:
```nix
{
  myoption = config.sops.secrets.mysecret.path;
}
```
You need to define the secret, even with just an empty attrset:
```nix
{
  sops.secrets.mysecret = {};
}
```
