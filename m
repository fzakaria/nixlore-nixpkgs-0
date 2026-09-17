From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comfyui: torch-bin cannot be substituted, so CUDA means building torch from source
Date: Thu, 17 Sep 2026 12:12:08 +0000
Message-ID: <553299.c5714136558@nixpkgs.nixlore.dev>
In-Reply-To: <553299@nixpkgs.nixlore.dev>
References: <553299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5714136558
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override appears to be unnecessary for rocm machines as well.

Is there a different way to express this than an override? An overlay defined in the module? or a check + instructions for defining an overlay? Move the override to the module as a .package option?

As an override inside the package it can't be shared with other packages on the machine that depend on torch. (even comfyui plugins that depend on torch). That makes it really easy to accidentally build 2 copies of a dependency that likes to consume all of system memory without baby sitting.
