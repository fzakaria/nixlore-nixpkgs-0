From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Tue, 06 Oct 2026 21:52:31 +0000
Message-ID: <570649.c6026129503@nixpkgs.nixlore.dev>
In-Reply-To: <570649@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#issuecomment-6026129503
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I've tried lots of variations to fix the versionCheckHook failure on Darwin, but it's still failing, apparently due to some config directory path lookup issue. I think that the package likely works completely fine on Darwin and just fails to run in the sandbox, but I can't verify this myself.
Any thoughts? Should I go ahead and set `doInstallCheck = !stdenv.hostPlatform.isDarwin`? Or does anyone want to debug this further?
My personal suggestion would be to set doInstallCheck as described and go ahead with the update without further testing on Darwin.
