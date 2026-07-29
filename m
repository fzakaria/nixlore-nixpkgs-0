From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconf-unwrapped: disable auto-updates
Date: Wed, 29 Jul 2026 08:39:17 +0000
Message-ID: <545802.c5115177835@nixpkgs.nixlore.dev>
In-Reply-To: <545802@nixpkgs.nixlore.dev>
References: <545802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545802#issuecomment-5115177835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: assuming that we do need two non-deprecated names for this, why not use something (IMHO) simpler like:
```diff
-  pkgconf-unwrapped = libpkgconf;
+  pkgconf-unwrapped = libpkgconf // {
+    passthru = lib.removeAttrs libpkgconf.passthru [ "updateScript" ];
+  };
```

_I somehow forgot to post a similar comment when cancelling my merge._
