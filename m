From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: liblinphone
Date: Thu, 18 Sep 2025 12:28:45 +0000
Message-ID: <432401.c3307188004@nixpkgs.nixlore.dev>
In-Reply-To: <432401@nixpkgs.nixlore.dev>
References: <432401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432401#issuecomment-3307188004
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

I've had a look at how Linphone is packaged both here in NixOS and in other distros, and it's a bit of a nightmare 😅 

They have a lot of bespoke libraries and patches to obscure ones, but I did manage to set up a separate repo as a flake with all the necessary components, as well as updated to the latest stable version here: https://github.com/Naxdy/linphone-nix

So far, everything builds save for the actual desktop app, which is currently failing at the linking stage. I'll be more than happy to upstream all of that, and even become a maintainer for this suite (if current maintainers have no objections, of course), since I used to use Linphone a lot before it broke.

I'll probably be a bit busy over the coming weeks, so if anyone wants to have a go at fixing the link issues, be my guest. Otherwise I'll "get to it when I get to it".

The main package is `linphone-desktop`, i.e. with Flakes, run:

```
nix build .#linphone-desktop
```

---

cc @jluttine for visibility
