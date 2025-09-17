From: "Midar" <Midar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Wed, 17 Sep 2025 10:44:50 +0000
Message-ID: <441043.c3302406791@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#issuecomment-3302406791
X-GitHub-Login: Midar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that `CODESIGN` needs to be set to a valid signing identity for ObjFW to build on macOS?

No. `configure` looks for the `codesign` tool and then sets `CODESIGN` to it. If `CODESIGN_IDENTITY` isn't manually set, it defaults to fake signing. Fake signing is almost always enough, but is required to use the .framework in an app that Xcode wants to sign. The fake signed ObjFW then gets re-signed with the proper key.

The `codesign` tool really should be there, as it's part of the SDK. I am guessing Nix does something weird to `PATH`? You could also try setting `CODESIGN="xcrun codesign"` to force going through the wrapper that finds tools from the SDK.
