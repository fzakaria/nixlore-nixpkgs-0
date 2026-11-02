From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: add more X libs to Avalonia.X11
Date: Mon, 02 Nov 2026 16:52:24 +0000
Message-ID: <582301.c6582927178@nixpkgs.nixlore.dev>
In-Reply-To: <582301@nixpkgs.nixlore.dev>
References: <582301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582301#issuecomment-6582927178
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what the avalonia code currently says:

```
        private const string libX11 = "libX11.so.6";
        private const string libX11Randr = "libXrandr.so.2";
        private const string libX11Ext = "libXext.so.6";
        private const string libXInput = "libXi.so.6";
        private const string libXCursor = "libXcursor.so.1";
        private const string libXFixes = "libXfixes.so.3";
```

libXfixes was only added recently, and may not even be in any releases.  Still, we should probably add it.  The rest are all 5+ years old.

In theory we could make these conditional on version, but that sounds like too much of a pain to me.
