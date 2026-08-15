From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: remove util-linuxMinimal assertion when building for Linux
Date: Sat, 15 Aug 2026 18:34:15 +0000
Message-ID: <509478.rc3789988693@nixpkgs.nixlore.dev>
In-Reply-To: <509478.patch.9da8edf8648b@nixpkgs.nixlore.dev>
References: <509478@nixpkgs.nixlore.dev> <509478.patch.9da8edf8648b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509478#discussion_r3789988693
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix

Any idea why there's a `? null` here? If there's no reason to keep it, I'd remove that as well to avoid `util-linuxMinimal` being `null` by default and therefore glib being built without libmount in case the `util-linuxMinimal` argument isn't passed. (Explicitly setting it to `null` when overriding would still be possible.)

```suggestion
  util-linuxMinimal,
```
