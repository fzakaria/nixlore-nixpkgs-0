From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.223.3
Date: Thu, 12 Feb 2026 18:24:37 +0000
Message-ID: <489714.c3892656088@nixpkgs.nixlore.dev>
In-Reply-To: <489714@nixpkgs.nixlore.dev>
References: <489714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489714#issuecomment-3892656088
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After building I found out that another place is broken now, so we might have to wait a bit longer:

Too bad, Ollama support since _v0.222.2_ would have been nice.
The flake from the project is not (yet properly?) cached, and installing it takes quite a while.

I discovered zed-industries/zed#26277 and these things came to mind.

- Couldn't the build process from the project itself be used?
  - It has a `flake.nix` and other scripts in the `nix` subfolder.
  - Could eliminate the need for adjustments to a `cargoHash`.
  - Would not duplicate any dependencies or other build instructions.
- Could such a cargo build be integrated into the _FHS_ environment from `nixpkgs`?
  - What exactly doesn't work without the _FHS_ environment?
  - Does installing `flake.nix` from the project without _FHS_ also have potential problems?
