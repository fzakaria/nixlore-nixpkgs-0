From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clight: settings not representable
Date: Wed, 18 Nov 2026 07:17:10 +0000
Message-ID: <588808.c6971854124@nixpkgs.nixlore.dev>
In-Reply-To: <588808@nixpkgs.nixlore.dev>
References: <588808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588808#issuecomment-6971854124
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this on nixpkgs master. The `services.clight.settings` option rejects lists containing attribute sets, which prevents configuring `monitor_override`.

The module's serializer also appears to use square brackets for all lists, so I'll check whether that needs adjusting as well.

I'd like to work on a fix and add regression tests for this.
