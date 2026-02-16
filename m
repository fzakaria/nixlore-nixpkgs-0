From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Mon, 16 Feb 2026 22:05:59 +0000
Message-ID: <462231.c3910693530@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#issuecomment-3910693530
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will probably switch back to running `collectstatic` at service initialisation.

Running `collectstatic` every time the service initializes is probably OK, but perhaps better would be to only run `collectstatic` if the current `umap` version is different from the version that `collectstatic` was last run as. I've noticed on my own instance that I have to delete all of the static files if I upgrade or various things in the web UI stop working. May need to force a cache refresh on the client too, but I haven't tested that extensively.
