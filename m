From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: Propagate qt6 when built withQt6
Date: Tue, 30 Jun 2026 19:42:03 +0000
Message-ID: <536748.c4847318454@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748#issuecomment-4847318454
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see. Thanks for explanation. It seems this would affect just one package (`parmmg`) in nixpkgs, which uses `vtk-full`. I'm fine with not merging this. We can have an override in our overlay.

But it took me some time to figure out why we have the failures and how to fix them, because the error happened in packages where vtk was only an indirect dependency at fourth level. On the other hand, if this is merged, users would see a clear error message from the hook telling them what to do.
