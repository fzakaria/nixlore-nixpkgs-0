From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBOOT: allow overriding defconfig with extraConfig
Date: Sun, 19 Apr 2026 00:23:06 +0000
Message-ID: <508662.c4274842635@nixpkgs.nixlore.dev>
In-Reply-To: <508662@nixpkgs.nixlore.dev>
References: <508662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508662#issuecomment-4274842635
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might break some builds if extraConfig is set without extra trailing new line like
extraConfig="CONFIG_OF_SMBIOS=y";

should i add new line silently or just throw an error if `!(lib.strings.hasSuffix "\n" extraConfig)`
