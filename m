From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: assetripper: opening files not possible
Date: Mon, 26 Jan 2026 22:14:31 +0000
Message-ID: <484171.c3802008904@nixpkgs.nixlore.dev>
In-Reply-To: <484171@nixpkgs.nixlore.dev>
References: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171#issuecomment-3802008904
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I think I see the problem](https://github.com/AssetRipper/AssetRipper.NativeDialogs/blob/43573a623ef0df9928a7d6b7525a922ad70b7f69/AssetRipper.NativeDialogs/ProcessExecutor.cs#L64). And I only tested it on non-NixOS, so BASH was installed in the usual location.
Not sure what the correct way of doing `command -v` is in C# (edit: it's Linux-specific, so enumerate `Environment.GetEnvironmentVariable("PATH").Split(':')` I guess? Or we do patchShebangs equivalent), but for now reverting seems reasonable.

edit: I would imagine it's broken in Nixpkgs `master` too, but again, I haven't tested on NixOS.
