From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 12:00:53 +0000
Message-ID: <543561.rc3614099443@nixpkgs.nixlore.dev>
In-Reply-To: <543561.patch.3365007706b9@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev> <543561.patch.3365007706b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#discussion_r3614099443
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch

This extension still requires GTop, it just imports it elsewhere. Without any patch, the extension fails to activate with:

```
Error: Requiring GTop, version none: Typelib file for namespace 'GTop' (any version) not found
```

This should also be reproducible via `nixosTests.gnome-extensions` because that extension is in `testExtensions`.
