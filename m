From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: skip config validation when cross-compiling
Date: Tue, 30 Dec 2025 08:20:40 +0000
Message-ID: <474509.c3698629162@nixpkgs.nixlore.dev>
In-Reply-To: <474509@nixpkgs.nixlore.dev>
References: <474509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474509#issuecomment-3698629162
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> config validation of a service like this is a valuable thing to have (may lose connectivity if config is malformed)

In case only config is changed, systemd should only `reload` the service, so config validation comes at runtime just before touching the already running service and failing to validate shouldn't break anything (until you attempt to restart the service, etc.)
