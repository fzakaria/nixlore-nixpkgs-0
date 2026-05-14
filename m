From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Thu, 14 May 2026 22:57:49 +0000
Message-ID: <516773.c4455421821@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4455421821
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they are using a custom nuget source for this package, no idea why buildDotnetModule is not using the nuget.config tho.

I don't understand why fetch-deps wouldn't work in this case.  It should respect nuget.config.  I'll try to find some time to take a look, but in the meantime, which versions of avalonia does it pull down when you remove your 'forked' dependencies, and from which source?

Edit: maybe it's due to the nuget.config not being in the root of the project.  You could try (as a hack) copying it there in preConfigure and running fetch-deps.
