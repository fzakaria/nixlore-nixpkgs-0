From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter/update.py: source from nvim-treesitter derivation
Date: Thu, 30 Jul 2026 00:40:00 +0000
Message-ID: <547258.c5124925967@nixpkgs.nixlore.dev>
In-Reply-To: <547258@nixpkgs.nixlore.dev>
References: <547258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547258#issuecomment-5124925967
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done due to a particular issue that cropped up recently with the grammar for `diff`, where the 6h difference between https://github.com/nvim-treesitter/nvim-treesitter/commit/a45a920ec04cda5624f6dea0ff6454c81c3ad2d5 and https://github.com/lumen-oss/nurr/commit/2b3855b020863b3e621bc0fd175f8d8f3c9a64d4 led to the incorrect version of the grammar being used in nixpkgs (this PR also fixes this by updating the grammars). I am curious as to what @khaneliman thinks about this approach to prevent issues like this from showing up again.
I am not familiar with the automation infrastructure in nixpkgs, so I'm not sure if this is a good idea. In particular, I am worried about having the updates to the grammar depend on the update to nvim-treesitter. Can we assume nvim-treesitter will be updated before the grammars?
