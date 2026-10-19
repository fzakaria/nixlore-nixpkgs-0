From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Mon, 19 Oct 2026 15:30:19 +0000
Message-ID: <549034.c6270949111@nixpkgs.nixlore.dev>
In-Reply-To: <549034@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#issuecomment-6270949111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked the module.  `programs.act.backend` now selects Docker (the default, since upstream only supports Docker) or Podman, and enables that engine.  On its own, act picks the Docker socket first and then the rootful Podman socket, so with Podman it is wrapped to use the rootless socket of the calling user, even when Docker is installed too.  A new NixOS test runs a workflow job in a container with each backend.
