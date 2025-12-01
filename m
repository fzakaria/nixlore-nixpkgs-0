From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Mon, 01 Dec 2025 18:21:29 +0000
Message-ID: <456547.c3598170055@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3598170055
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have a problem with tests timing out. They're not being called in the checkPhase, but directly as part of the build. See https://hydra.nixos.org/build/311170764/nixlog/3

This succeded when it was run on a lightly loaded machine, but fails when Hydra is slammed.
