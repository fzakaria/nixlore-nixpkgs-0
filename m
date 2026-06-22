From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 14:06:50 +0000
Message-ID: <525323.c4769150587@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4769150587
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically for rocq 9.2, I think we should be patching it anyway. Rocq upstream is not using the rocq extension for dune, although they have it enabled in their dune-project file. There are `dune.disabled` files that make use of the extension, but they are disabled. The idea is that they can easily be renamed allowing the extension to be used instead of the custom dune rule generation that rocq has. From nixpkgs' side, patching dune-project to remove the offending line will fix older Rocq/Coq versions withe newer dune.
