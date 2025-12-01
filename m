From: "gb-solis" <gb-solis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3?= =?utf-8?q?=C3=B5=C3=B1...)_on_some_GTK_apps?=
Date: Mon, 01 Dec 2025 22:22:58 +0000
Message-ID: <464473.c3599216618@nixpkgs.nixlore.dev>
In-Reply-To: <464473@nixpkgs.nixlore.dev>
References: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473#issuecomment-3599216618
X-GitHub-Login: gb-solis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, what I ran into was an IBus bug on `pt_BR.UTF-8` locales (vide https://github.com/ibus/ibus/issues/2825), that'll be solved in the next release. For the time being, appending
```
include "%L"
<dead_acute> <c> : "ç"   ccedilla
<dead_acute> <C> : "Ç"
```
to `%HOME/.XCompose` fixes it.
