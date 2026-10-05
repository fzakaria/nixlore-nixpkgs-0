From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31: fix CVE-2024-53920
Date: Mon, 05 Oct 2026 14:57:35 +0000
Message-ID: <563590.c5997055809@nixpkgs.nixlore.dev>
In-Reply-To: <563590@nixpkgs.nixlore.dev>
References: <563590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563590#issuecomment-5997055809
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so, if you get
```elisp
Disabling eglot-flymake-backend in <FILENAME> (untrusted content)
```
this is the cause for it. If you only edit trusted content and you don't want to mess around you can just set
```elisp
(function-put 'eglot-flymake-backend 'flymake-always-safe t)
```
in your init file.

(Leaving this here for SEO, it took me a while to arrive here)
