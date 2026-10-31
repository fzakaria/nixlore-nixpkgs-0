From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yopass: init service
Date: Sat, 31 Oct 2026 15:53:47 +0000
Message-ID: <557242.c6545682623@nixpkgs.nixlore.dev>
In-Reply-To: <557242@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242#issuecomment-6545682623
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lassulus :  Thanks for the review! Addressed in the latest push

- `ADDRESS` and `FILE_STORE_PATH` now have `mkDefaults` (`127.0.0.1` and `/var/lib/yopass/files`).
- A `FILE_STORE_PATH` outside the state directory is added to `ReadWritePaths`, the service runs with `DynamicUser` (user/group options removed).
- Settings is a plain `attrsOf` without float/path.
- The package now has `passthru.tests`.
 
Both NixOS tests pass locally.
